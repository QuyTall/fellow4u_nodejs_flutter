// lib/screens/trips/my_trips_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/trip_provider.dart';
import '../../models/trip_model.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import 'create_new_trip_screen.dart';
import 'trip_detail_screen.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});
  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> with SingleTickerProviderStateMixin {
  late TabController _tc;

  @override
  void initState() {
    super.initState();
    _tc = TabController(length: 4, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userId = context.read<AuthProvider>().user?.id ?? '';
      if (userId.isNotEmpty) context.read<TripProvider>().listenMyTrips(userId);
    });
  }

  @override
  void dispose() { _tc.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            expandedHeight: 155, pinned: true, backgroundColor: AppColors.primary, automaticallyImplyLeading: false,
            bottom: PreferredSize(preferredSize: const Size.fromHeight(40),
              child: TabBar(controller: _tc, isScrollable: true, indicatorColor: Colors.white, indicatorWeight: 2.5,
                labelColor: Colors.white, unselectedLabelColor: Colors.white60,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                tabs: const [Tab(text: 'Current'), Tab(text: 'Next Trips'), Tab(text: 'Past'), Tab(text: 'Wishlist')])),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 16, bottom: 50),
              title: const Text('My Trips', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
              background: Stack(fit: StackFit.expand, children: [
                SafeImage('https://picsum.photos/600/200?random=110', fit: BoxFit.cover),
                Container(color: Colors.black.withOpacity(0.25)),
              ]),
            ),
          ),
        ],
        body: TabBarView(controller: _tc, children: [
          _buildTab(TripModel.statusInProgress),
          _buildTab('next'),
          _buildTab(TripModel.statusCompleted),
          _buildWishlist(),
        ]),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary, elevation: 2,
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateNewTripScreen())),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }

  Widget _buildTab(String status) {
    return Consumer<TripProvider>(builder: (_, prov, __) {
      if (prov.isLoading) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
      if (prov.error != null) return Center(child: Text('Lỗi: ${prov.error}', style: const TextStyle(color: Colors.red)));
      final trips = status == 'next'
        ? prov.trips.where((t) => t.status == TripModel.statusPending || t.status == TripModel.statusConfirmed).toList()
        : prov.trips.where((t) => t.status == status).toList();
      if (trips.isEmpty) return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Icon(Icons.luggage_outlined, size: 64, color: AppColors.textLight),
        const SizedBox(height: 12),
        const Text('Chưa có chuyến đi', style: TextStyle(color: AppColors.textGrey)),
        if (status == 'next') const Text('Bấm + để tạo mới', style: TextStyle(color: AppColors.textLight, fontSize: 13)),
      ]));
      return ListView.builder(
        padding: const EdgeInsets.fromLTRB(14,14,14,80), itemCount: trips.length,
        itemBuilder: (_, i) => Padding(padding: const EdgeInsets.only(bottom: 12),
          child: _TripCard(trip: trips[i], onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TripDetailScreen())))),
      );
    });
  }

  Widget _buildWishlist() => const Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
    Icon(Icons.favorite_border, size: 64, color: AppColors.textLight),
    SizedBox(height: 12),
    Text('Danh sách yêu thích trống', style: TextStyle(color: AppColors.textGrey)),
  ]));
}

class _TripCard extends StatelessWidget {
  final TripModel trip; final VoidCallback onTap;
  const _TripCard({required this.trip, required this.onTap});
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 8, offset: const Offset(0,2))]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Stack(children: [
        ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
          child: SafeImage('https://picsum.photos/400/120?random=${trip.city.hashCode % 50}', width: double.infinity, height: 100)),
        Positioned(top: 8, left: 8, child: _StatusBadge(status: trip.status)),
      ]),
      Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('${trip.city} Trip', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 5),
        Row(children: [const Icon(Icons.calendar_today, size: 11, color: AppColors.textGrey), const SizedBox(width: 3),
          Text('${trip.date.day}/${trip.date.month}/${trip.date.year}', style: const TextStyle(fontSize: 11, color: AppColors.textGrey))]),
        const SizedBox(height: 3),
        Row(children: [const Icon(Icons.access_time, size: 11, color: AppColors.textGrey), const SizedBox(width: 3),
          Text('${trip.timeFrom} - ${trip.timeTo}', style: const TextStyle(fontSize: 11, color: AppColors.textGrey))]),
        const SizedBox(height: 3),
        Row(children: [const Icon(Icons.people_outline, size: 11, color: AppColors.textGrey), const SizedBox(width: 3),
          Text('${trip.numTravelers} travelers', style: const TextStyle(fontSize: 11, color: AppColors.textGrey))]),
        const SizedBox(height: 10),
        GestureDetector(onTap: onTap, child: Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(20)),
          child: const Text('Detail', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)))),
      ])),
    ]),
  );
}

class _StatusBadge extends StatelessWidget {
  final String status;
  const _StatusBadge({required this.status});
  @override
  Widget build(BuildContext context) {
    final m = {
      TripModel.statusPending:    ['Waiting',     Colors.orange],
      TripModel.statusConfirmed:  ['Confirmed',   AppColors.primary],
      TripModel.statusInProgress: ['In Progress', Colors.blue],
      TripModel.statusCompleted:  ['Completed',   Colors.green],
    };
    final d = m[status] ?? ['Unknown', Colors.grey];
    return Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(color: d[1] as Color, borderRadius: BorderRadius.circular(10)),
      child: Text(d[0] as String, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)));
  }
}

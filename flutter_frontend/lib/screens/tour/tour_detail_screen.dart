// lib/screens/tour/tour_detail_screen.dart
import 'package:flutter/material.dart';
import '../../models/tour_model.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class TourDetailScreen extends StatefulWidget {
  final TourModel? tour;
  const TourDetailScreen({super.key, this.tour});
  @override
  State<TourDetailScreen> createState() => _TourDetailScreenState();
}

class _TourDetailScreenState extends State<TourDetailScreen> {
  int _dayTab = 0;

  @override
  Widget build(BuildContext context) {
    final tour = widget.tour;
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 220, pinned: true, backgroundColor: AppColors.primary,
          leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
          flexibleSpace: FlexibleSpaceBar(
            background: SafeImage(tour?.imageUrl ?? 'https://picsum.photos/600/280?random=100', fit: BoxFit.cover)),
        ),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(child: Text(tour?.title ?? 'Tour', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
            Text(tour?.priceDisplay ?? '\$0.00', style: const TextStyle(fontSize: 18, color: AppColors.primary, fontWeight: FontWeight.bold)),
          ]),
          const SizedBox(height: 6),
          StarRating(rating: tour?.avgRating ?? 0, reviewCount: tour?.reviewCount ?? 0),
          const Divider(height: 24),
          const Text('Summary', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _InfoRow(label: 'Duration',        value: tour?.duration      ?? ''),
          _InfoRow(label: 'Departure Date',  value: tour?.date          ?? ''),
          _InfoRow(label: 'Provider',        value: tour?.providerName  ?? ''),
          const Divider(height: 24),
          const Text('Schedule', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Row(children: [
            _DayTab(label: 'Day 1', active: _dayTab == 0, onTap: () => setState(() => _dayTab = 0)),
            const SizedBox(width: 8),
            _DayTab(label: 'Day 2', active: _dayTab == 1, onTap: () => setState(() => _dayTab = 1)),
          ]),
          const SizedBox(height: 14),
          const _SchedItem(time: '6:00AM',  color: Colors.orange),
          const _SchedItem(time: '10:00AM', color: AppColors.primary),
          const _SchedItem(time: '1:00PM',  color: AppColors.primary),
          const _SchedItem(time: '5:00PM',  color: AppColors.primary),
          const Divider(height: 24),
          const Text('Price', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          _PriceRow(label: 'Adult (>10 years old)',       price: tour?.priceDisplay ?? '\$0.00'),
          _PriceRow(
            label: 'Child (5-10 years old)',
            price: tour != null ? '\$${(tour.price * 0.8).toStringAsFixed(0)}.00' : '\$0.00',
          ),
          const _PriceRow(label: 'Child (<5 years old)',  price: 'Free'),
          const SizedBox(height: 24),
          PrimaryButton(text: 'BOOK THIS TOUR'),
          const SizedBox(height: 20),
        ]))),
      ]),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label, value;
  const _InfoRow({required this.label, required this.value});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 8),
    child: Row(children: [
      SizedBox(width: 130, child: Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 13))),
      Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
    ]));
}

class _DayTab extends StatelessWidget {
  final String label; final bool active; final VoidCallback onTap;
  const _DayTab({required this.label, required this.active, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Container(padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
      decoration: BoxDecoration(color: active ? AppColors.primary : Colors.white,
        border: Border.all(color: active ? AppColors.primary : AppColors.divider),
        borderRadius: BorderRadius.circular(20)),
      child: Text(label, style: TextStyle(color: active ? Colors.white : AppColors.textGrey, fontWeight: FontWeight.bold))));
}

class _SchedItem extends StatelessWidget {
  final String time; final Color color;
  const _SchedItem({required this.time, required this.color});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 12),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      SizedBox(width: 70, child: Text(time, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12))),
      Column(children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        Container(width: 1, height: 40, color: Colors.grey.shade200),
      ]),
      const SizedBox(width: 10),
      const Expanded(child: Text('Lorem ipsum is simply dummy text of the printing industry.',
        style: TextStyle(color: AppColors.textGrey, fontSize: 12, height: 1.5))),
    ]));
}

class _PriceRow extends StatelessWidget {
  final String label, price;
  const _PriceRow({required this.label, required this.price});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 8),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: const TextStyle(color: AppColors.textGrey, fontSize: 13)),
      Text(price, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
    ]));
}

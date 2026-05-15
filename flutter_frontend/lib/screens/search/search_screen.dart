// lib/screens/search/search_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/explore_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../guide/guide_detail_screen.dart';
import '../tour/tour_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl   = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExploreProvider>().startListening();
    });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final explore = context.watch<ExploreProvider>();

    final guides = explore.guides.where((g) =>
      _query.isEmpty ||
      g.fullName.toLowerCase().contains(_query.toLowerCase()) ||
      g.location.toLowerCase().contains(_query.toLowerCase())).toList();

    final tours = explore.tours.where((t) =>
      _query.isEmpty ||
      t.title.toLowerCase().contains(_query.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: Column(children: [
        Padding(padding: const EdgeInsets.fromLTRB(16,16,16,0), child: Row(children: [
          if (Navigator.canPop(context))
            GestureDetector(onTap: () => Navigator.pop(context),
              child: const Padding(padding: EdgeInsets.only(right: 8), child: Icon(Icons.close, size: 22))),
          Expanded(child: TextField(controller: _ctrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(hintText: 'Where you want to explore'))),
        ])),
        const SizedBox(height: 8),
        Expanded(child: _query.isEmpty
          ? _buildEmpty()
          : _buildResults(guides, tours, explore)),
      ])),
    );
  }

  Widget _buildEmpty() => ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Popular destinations', style: TextStyle(color: AppColors.textGrey, fontSize: 13)),
    const SizedBox(height: 10),
    ...['Danang, Vietnam', 'Ho Chi Minh, Vietnam', 'Hanoi, Vietnam'].map((p) =>
      GestureDetector(onTap: () => setState(() { _query = p; _ctrl.text = p; }),
        child: Padding(padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(p, style: const TextStyle(fontSize: 15))))),
  ]);

  Widget _buildResults(guides, tours, ExploreProvider explore) => ListView(
    padding: const EdgeInsets.all(16),
    children: [
      Text('Guides in $_query', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 12),
      if (guides.isEmpty)
        const Text('Không tìm thấy guide', style: TextStyle(color: AppColors.textGrey))
      else
        GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.88, crossAxisSpacing: 12, mainAxisSpacing: 12),
          itemCount: guides.length,
          itemBuilder: (_, i) => GuideCard(
            name: guides[i].fullName, location: guides[i].location, rating: guides[i].avgRating, reviews: guides[i].reviewCount,
            imagePath: guides[i].avatarUrl ?? 'https://picsum.photos/200/200?random=$i',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GuideDetailScreen(guide: guides[i]))))),
      const SizedBox(height: 20),
      Text('Tours in $_query', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      const SizedBox(height: 12),
      if (tours.isEmpty)
        const Text('Không tìm thấy tour', style: TextStyle(color: AppColors.textGrey))
      else
        Column(children: tours.map((t) => Padding(padding: const EdgeInsets.only(bottom: 12),
          child: TourCard(title: t.title, date: t.date, duration: t.duration, price: t.priceDisplay,
            imagePath: t.imageUrl ?? 'https://picsum.photos/400/200?random=${tours.indexOf(t)}',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TourDetailScreen(tour: t)))))).toList()),
    ],
  );
}

// lib/screens/explore/explore_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/explore_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../guide/guide_detail_screen.dart';
import '../tour/tour_detail_screen.dart';
import '../search/search_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExploreProvider>().startListening();
    });
  }

  @override
  Widget build(BuildContext context) {
    final explore = context.watch<ExploreProvider>();
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 155, pinned: true, backgroundColor: AppColors.primary, automaticallyImplyLeading: false,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [AppColors.primary, AppColors.primaryDark])),
              child: SafeArea(child: Padding(padding: const EdgeInsets.fromLTRB(16,12,16,12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('Explore', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                GestureDetector(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchScreen())),
                  child: Container(height: 42, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(21)),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: const Row(children: [Icon(Icons.search, color: AppColors.textGrey, size: 18), SizedBox(width: 8),
                      Text('Hi, where do you want to explore?', style: TextStyle(color: AppColors.textGrey, fontSize: 13))]))),
              ]))),
            ),
          ),
        ),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SectionHeader(title: 'Best Guides', onAction: () {}),
          const SizedBox(height: 12),
          if (explore.isLoading)
            const Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator(color: AppColors.primary)))
          else if (explore.error != null)
            Center(child: Text('Lỗi: ${explore.error}', style: const TextStyle(color: Colors.red)))
          else if (explore.guides.isEmpty)
            const Center(child: Text('Chưa có guide nào', style: TextStyle(color: AppColors.textGrey)))
          else
            GridView.builder(
              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.88, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: explore.guides.length,
              itemBuilder: (_, i) {
                final g = explore.guides[i];
                return GuideCard(name: g.fullName, location: g.location, rating: g.avgRating, reviews: g.reviewCount,
                  imagePath: g.avatarUrl ?? 'https://picsum.photos/200/200?random=$i',
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => GuideDetailScreen(guide: g))));
              },
            ),
          const SizedBox(height: 22),
          SectionHeader(title: 'Featured Tours', onAction: () {}),
          const SizedBox(height: 12),
          if (explore.tours.isEmpty)
            const Center(child: Text('Chưa có tour nào', style: TextStyle(color: AppColors.textGrey)))
          else
            ...explore.tours.map((t) => Padding(padding: const EdgeInsets.only(bottom: 12),
              child: TourCard(title: t.title, date: t.date, duration: t.duration, price: t.priceDisplay,
                imagePath: t.imageUrl ?? 'https://picsum.photos/400/200?random=${explore.tours.indexOf(t)}',
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TourDetailScreen(tour: t)))))),
          const SizedBox(height: 20),
        ]))),
      ]),
    );
  }
}

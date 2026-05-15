// lib/screens/guide/guide_detail_screen.dart
import 'package:flutter/material.dart';
import '../../models/guide_model.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import '../trips/create_new_trip_screen.dart';

class GuideDetailScreen extends StatelessWidget {
  final GuideModel? guide;
  const GuideDetailScreen({super.key, this.guide});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(
          expandedHeight: 220, pinned: true, backgroundColor: AppColors.primary,
          flexibleSpace: FlexibleSpaceBar(
            background: SafeImage(
              guide?.avatarUrl ?? 'https://picsum.photos/600/300?random=50',
              fit: BoxFit.cover,
            ),
          ),
          leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        ),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(guide?.fullName ?? 'Guide', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              StarRating(rating: guide?.avgRating ?? 0, reviewCount: guide?.reviewCount ?? 0),
              const SizedBox(height: 4),
              Text(guide?.languages.join('  ·  ') ?? '', style: const TextStyle(color: AppColors.textGrey, fontSize: 12)),
              const SizedBox(height: 4),
              Row(children: [
                const Icon(Icons.location_on, size: 13, color: AppColors.primary),
                Text(guide?.location ?? '', style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
              ]),
            ])),
            Column(children: [
              Text('\$${guide?.feePerHour.toStringAsFixed(0) ?? '0'}/hour',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
            ]),
          ]),
          const SizedBox(height: 16),
          Text(guide?.bio ?? 'Experienced local guide ready to show you around.',
            style: const TextStyle(color: AppColors.textGrey, fontSize: 13, height: 1.6)),
          const SizedBox(height: 24),
          PrimaryButton(text: 'CHOOSE THIS GUIDE',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateNewTripScreen()))),
          const SizedBox(height: 20),
        ]))),
      ]),
    );
  }
}

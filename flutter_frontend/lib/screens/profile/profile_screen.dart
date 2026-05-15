// lib/screens/profile/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';
import 'profile_settings_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().user;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(slivers: [
        SliverAppBar(expandedHeight: 200, pinned: true, backgroundColor: AppColors.primary, automaticallyImplyLeading: false,
          actions: [IconButton(icon: const Icon(Icons.settings_outlined, color: Colors.white),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileSettingsScreen())))],
          flexibleSpace: FlexibleSpaceBar(background: Stack(fit: StackFit.expand, children: [
            SafeImage('https://picsum.photos/600/250?random=200', fit: BoxFit.cover),
            Container(color: Colors.black26),
            Positioned(bottom: 16, left: 16, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              user?.avatarUrl != null
                ? ClipRRect(borderRadius: BorderRadius.circular(36), child: SafeImage(user!.avatarUrl!, width: 72, height: 72))
                : Container(width: 72, height: 72, decoration: BoxDecoration(color: Colors.white.withOpacity(0.3), shape: BoxShape.circle),
                    child: Center(child: Text(user?.fullName.isNotEmpty == true ? user!.fullName[0].toUpperCase() : 'U',
                      style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)))),
              const SizedBox(height: 8),
              Text(user?.fullName ?? '', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
              Text(user?.email ?? '', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              const SizedBox(height: 6),
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(12)),
                child: Text(user?.role.toUpperCase() ?? '', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
            ])),
          ]))),
        SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const SectionHeader(title: 'My Photos'),
          const SizedBox(height: 10),
          SizedBox(height: 90, child: Row(children: List.generate(4, (i) => Expanded(child: Padding(
            padding: EdgeInsets.only(right: i < 3 ? 3 : 0),
            child: ClipRRect(borderRadius: BorderRadius.circular(6), child: SafeImage('https://picsum.photos/100/100?random=${210 + i}', height: 90))))))),
          const SizedBox(height: 22),
          const SectionHeader(title: 'My Journeys'),
          const SizedBox(height: 12),
          _JourneyCard(title: 'A memory in Danang', loc: 'Danang, Vietnam', date: 'Jan 25, 2020', likes: 314, seed: 214),
          _JourneyCard(title: 'Sapa in spring',     loc: 'Sapa, Vietnam',   date: 'Jan 23, 2020', likes: 214, seed: 215),
          const SizedBox(height: 20),
        ]))),
      ]),
    );
  }
}

class _JourneyCard extends StatelessWidget {
  final String title, loc, date; final int likes, seed;
  const _JourneyCard({required this.title, required this.loc, required this.date, required this.likes, required this.seed});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 8)]),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
        child: SafeImage('https://picsum.photos/400/160?random=$seed', width: double.infinity, height: 150)),
      Padding(padding: const EdgeInsets.all(12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
        const SizedBox(height: 4),
        Row(children: [const Icon(Icons.location_on, size: 12, color: AppColors.primary),
          Text(loc, style: const TextStyle(fontSize: 12, color: AppColors.textGrey)),
          const Spacer(), Text(date, style: const TextStyle(fontSize: 12, color: AppColors.textGrey))]),
        const SizedBox(height: 4),
        Row(children: [const Icon(Icons.favorite_border, size: 13, color: AppColors.textGrey), const SizedBox(width: 3),
          Text('$likes Likes', style: const TextStyle(fontSize: 12, color: AppColors.textGrey))]),
      ])),
    ]),
  );
}

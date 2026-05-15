// lib/widgets/common_widgets.dart
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

// Safe Image Widget
class SafeImage extends StatelessWidget {
  final String url;
  final double? width, height;
  final BoxFit fit;
  const SafeImage(this.url, {super.key, this.width, this.height, this.fit = BoxFit.cover});
  @override
  Widget build(BuildContext context) => Image.network(
    url, width: width, height: height, fit: fit,
    errorBuilder: (_, __, ___) => Container(
      width: width, height: height, color: AppColors.tealLight,
      child: const Icon(Icons.image_outlined, color: AppColors.textGrey)),
    loadingBuilder: (_, child, prog) => prog == null ? child : Container(
      width: width, height: height, color: AppColors.tealLight,
      child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary))),
  );
}

// Safe Avatar
class SafeAvatar extends StatelessWidget {
  final String? url;
  final double radius;
  const SafeAvatar({super.key, this.url, this.radius = 20});
  @override
  Widget build(BuildContext context) {
    final size = radius * 2;
    if (url == null || url!.isEmpty) return _fallback(size);
    return SizedBox(width: size, height: size,
      child: ClipRRect(borderRadius: BorderRadius.circular(radius),
        child: Image.network(url!, width: size, height: size, fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _fallback(size))));
  }
  Widget _fallback(double size) => Container(width: size, height: size,
    decoration: BoxDecoration(color: AppColors.tealLight, shape: BoxShape.circle),
    child: const Icon(Icons.person, color: AppColors.primary, size: 20));
}

// Primary Button
class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const PrimaryButton({super.key, required this.text, this.onTap});
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity, height: 50,
    child: ElevatedButton(onPressed: onTap, child: Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, letterSpacing: 1))));
}

// Star Rating
class StarRating extends StatelessWidget {
  final double rating;
  final int reviewCount;
  const StarRating({super.key, required this.rating, this.reviewCount = 0});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    const Icon(Icons.star, color: Colors.amber, size: 13),
    const SizedBox(width: 2),
    Text(rating.toStringAsFixed(1), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
    if (reviewCount > 0) Text(' ($reviewCount)', style: const TextStyle(fontSize: 10, color: AppColors.textGrey)),
  ]);
}

// Section Header
class SectionHeader extends StatelessWidget {
  final String title, actionText;
  final VoidCallback? onAction;
  const SectionHeader({super.key, required this.title, this.actionText = 'SEE MORE', this.onAction});
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      GestureDetector(onTap: onAction, child: Text(actionText, style: const TextStyle(color: AppColors.primary, fontSize: 12))),
    ],
  );
}

// Guide Card
class GuideCard extends StatelessWidget {
  final String name, location, imagePath;
  final double rating;
  final int reviews;
  final VoidCallback? onTap;
  const GuideCard({super.key, required this.name, required this.location, required this.imagePath, required this.rating, required this.reviews, this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(borderRadius: BorderRadius.circular(10), child: SafeImage(imagePath, width: double.infinity, height: 110)),
      const SizedBox(height: 5),
      StarRating(rating: rating, reviewCount: reviews),
      const SizedBox(height: 2),
      Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      Row(children: [
        const Icon(Icons.location_on, size: 11, color: AppColors.primary),
        Expanded(child: Text(location, style: const TextStyle(fontSize: 11, color: AppColors.textGrey), overflow: TextOverflow.ellipsis)),
      ]),
    ]),
  );
}

// Tour Card
class TourCard extends StatelessWidget {
  final String title, date, duration, price, imagePath;
  final bool isFavorite;
  final VoidCallback? onTap;
  const TourCard({super.key, required this.title, required this.date, required this.duration, required this.price, required this.imagePath, this.isFavorite = false, this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.07), blurRadius: 8, offset: const Offset(0,2))]),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Stack(children: [
          ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(12)), child: SafeImage(imagePath, width: double.infinity, height: 130)),
          Positioned(top: 8, right: 8, child: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? AppColors.primary : Colors.white, size: 20)),
        ]),
        Padding(padding: const EdgeInsets.all(10), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.calendar_today, size: 11, color: AppColors.textGrey), const SizedBox(width: 3),
            Text(date, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
          ]),
          const SizedBox(height: 2),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Row(children: [const Icon(Icons.access_time, size: 11, color: AppColors.textGrey), const SizedBox(width: 3),
              Text(duration, style: const TextStyle(fontSize: 11, color: AppColors.textGrey))]),
            Text(price, style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 14)),
          ]),
        ])),
      ]),
    ),
  );
}

// Bottom Navigation Bar
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final int notifCount;
  const AppBottomNav({super.key, required this.currentIndex, required this.onTap, this.notifCount = 0});
  @override
  Widget build(BuildContext context) => BottomNavigationBar(
    currentIndex: currentIndex, onTap: onTap,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: AppColors.primary,
    unselectedItemColor: Colors.grey.shade400,
    showSelectedLabels: false, showUnselectedLabels: false,
    backgroundColor: Colors.white, elevation: 8,
    items: [
      const BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: 'Explore'),
      const BottomNavigationBarItem(icon: Icon(Icons.luggage_outlined),  activeIcon: Icon(Icons.luggage),  label: 'Trips'),
      const BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), activeIcon: Icon(Icons.chat_bubble), label: 'Chat'),
      BottomNavigationBarItem(label: 'Notif',
        icon: Stack(clipBehavior: Clip.none, children: [
          const Icon(Icons.notifications_outlined),
          if (notifCount > 0) Positioned(top: -4, right: -4, child: Container(width: 16, height: 16,
            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
            child: Center(child: Text('$notifCount', style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold))))),
        ]),
        activeIcon: const Icon(Icons.notifications),
      ),
      const BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
    ],
  );
}

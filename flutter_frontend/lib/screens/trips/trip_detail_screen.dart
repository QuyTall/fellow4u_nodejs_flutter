// lib/screens/trips/trip_detail_screen.dart
import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

enum TripMode { current, nextConfirmed, nextOffers, nextWaiting }

class TripDetailScreen extends StatelessWidget {
  final TripMode mode;
  const TripDetailScreen({super.key, this.mode = TripMode.nextWaiting});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Trip Detail'), backgroundColor: AppColors.primary,
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context))),
      body: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Dragon Bridge Trip', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Row(children: [Icon(Icons.location_on, size: 14, color: AppColors.primary), Text('Danang, Vietnam', style: TextStyle(fontSize: 13, color: AppColors.textGrey))]),
        const SizedBox(height: 8),
        const Row(children: [Icon(Icons.calendar_today, size: 14, color: AppColors.textGrey), SizedBox(width: 4), Text('Jan 20, 2024', style: TextStyle(fontSize: 13, color: AppColors.textGrey))]),
        const SizedBox(height: 8),
        const Row(children: [Icon(Icons.access_time, size: 14, color: AppColors.textGrey), SizedBox(width: 4), Text('8:00 AM - 5:00 PM', style: TextStyle(fontSize: 13, color: AppColors.textGrey))]),
        const SizedBox(height: 24),
        if (mode == TripMode.nextWaiting)
          Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.tealLight, borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [Icon(Icons.hourglass_empty, color: AppColors.primary), SizedBox(width: 8), Text('Please wait for guide offers...', style: TextStyle(color: AppColors.primary))])),
        if (mode == TripMode.nextConfirmed) ...[
          PrimaryButton(text: 'CHAT WITH GUIDE'),
          const SizedBox(height: 12),
          PrimaryButton(text: 'PAY NOW'),
        ],
        if (mode == TripMode.current)
          PrimaryButton(text: 'MARK AS FINISHED'),
      ])),
    );
  }
}

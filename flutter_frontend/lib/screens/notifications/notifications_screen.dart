// lib/screens/notifications/notifications_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/notification_provider.dart';
import '../../models/notification_model.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final userId = context.read<AuthProvider>().user?.id ?? '';
      if (userId.isNotEmpty) context.read<NotificationProvider>().startListening(userId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(slivers: [
        SliverAppBar(expandedHeight: 130, pinned: true, backgroundColor: AppColors.primary, automaticallyImplyLeading: false,
          actions: [IconButton(icon: const Icon(Icons.done_all, color: Colors.white, size: 22), onPressed: () {
            final userId = context.read<AuthProvider>().user?.id ?? '';
            context.read<NotificationProvider>().startListening(userId);
          })],
          flexibleSpace: FlexibleSpaceBar(titlePadding: const EdgeInsets.only(left: 16, bottom: 14),
            title: const Text('Notifications', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
            background: Stack(fit: StackFit.expand, children: [
              SafeImage('https://picsum.photos/600/150?random=189', fit: BoxFit.cover),
              Container(color: Colors.black.withOpacity(0.25))]))),
        Consumer<NotificationProvider>(builder: (_, prov, __) {
          if (prov.notifications.isEmpty) return const SliverFillRemaining(child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.notifications_none, size: 60, color: AppColors.textLight),
            SizedBox(height: 12),
            Text('Chưa có thông báo', style: TextStyle(color: AppColors.textGrey)),
          ])));
          return SliverList(delegate: SliverChildBuilderDelegate((_, i) {
            final n = prov.notifications[i];
            return _NotifItem(notif: n, onTap: () => prov.markAsRead(n.id));
          }, childCount: prov.notifications.length));
        }),
      ]),
    );
  }
}

class _NotifItem extends StatelessWidget {
  final NotificationModel notif; final VoidCallback onTap;
  const _NotifItem({required this.notif, required this.onTap});
  @override
  Widget build(BuildContext context) => GestureDetector(onTap: onTap,
    child: Container(
      color: notif.isRead ? Colors.white : AppColors.tealLight.withOpacity(0.3),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        notif.isAppNotif
          ? Container(width: 42, height: 42, decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
              child: const Center(child: Text('b', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic))))
          : const SafeAvatar(url: 'https://picsum.photos/42/42?random=10', radius: 21),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(notif.message, style: TextStyle(fontSize: 13, color: AppColors.textDark, height: 1.45, fontWeight: notif.isRead ? FontWeight.normal : FontWeight.w500)),
          const SizedBox(height: 4),
          Text(notif.timeDisplay, style: const TextStyle(fontSize: 11, color: AppColors.textGrey)),
        ])),
        if (!notif.isRead) Container(width: 8, height: 8, margin: const EdgeInsets.only(top: 4),
          decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle)),
      ]),
    ));
}

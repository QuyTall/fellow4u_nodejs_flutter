// lib/providers/notification_provider.dart
import 'package:flutter/material.dart';
import '../models/notification_model.dart';
import '../services/notification_service.dart';

class NotificationProvider extends ChangeNotifier {
  final _service = NotificationService();

  List<NotificationModel> _notifications = [];
  String? _error;

  List<NotificationModel> get notifications => _notifications;
  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<void> startListening(String userId) async {
    try {
      _notifications = await _service.getNotifications();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> markAsRead(String notifId) async {
    await _service.markAsRead(notifId);
    final i = _notifications.indexWhere((n) => n.id == notifId);
    if (i >= 0) {
      _notifications[i] = NotificationModel(
        id: _notifications[i].id,
        userId: _notifications[i].userId,
        type: _notifications[i].type,
        message: _notifications[i].message,
        isRead: true,
        createdAt: _notifications[i].createdAt,
      );
      notifyListeners();
    }
  }
}

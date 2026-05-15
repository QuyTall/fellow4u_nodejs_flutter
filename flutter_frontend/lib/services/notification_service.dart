// lib/services/notification_service.dart
import '../models/notification_model.dart';
import '../constants/api_constants.dart';
import 'api_service.dart';

class NotificationService {
  Future<List<NotificationModel>> getNotifications() async {
    final r = await ApiService.get(ApiConstants.notifications);
    return (r['data'] as List).map((e) => NotificationModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> markAsRead(String notifId) async {
    await ApiService.put('${ApiConstants.notifications}/$notifId/read', {});
  }
}

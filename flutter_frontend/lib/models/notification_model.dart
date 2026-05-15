// lib/models/notification_model.dart
class NotificationModel {
  final String   id;
  final String   userId;
  final String   type;
  final String   message;
  final bool     isRead;
  final DateTime createdAt;

  static const String typeOfferReceived = 'offer_received';
  static const String typeTripConfirmed = 'trip_confirmed';
  static const String typeReviewRequest = 'review_request';
  static const String typeTripCreated   = 'trip_created';

  const NotificationModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.message,
    required this.isRead,
    required this.createdAt,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> j) => NotificationModel(
    id:        j['id']?.toString()  ?? '',
    userId:    j['user_id']?.toString()  ?? '',
    type:      j['type']            ?? '',
    message:   j['message']         ?? '',
    isRead:    j['is_read'] == 1 || j['is_read'] == true,
    createdAt: DateTime.tryParse(j['created_at']?.toString() ?? '') ?? DateTime.now(),
  );

  String get timeDisplay {
    const m = ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    return '${m[createdAt.month - 1]} ${createdAt.day}';
  }

  bool get isAppNotif => type == typeReviewRequest || type == typeTripConfirmed || type == typeTripCreated;
}

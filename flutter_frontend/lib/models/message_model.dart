// lib/models/message_model.dart
class MessageModel {
  final String   id;
  final String   senderId;
  final String   receiverId;
  final String   content;
  final DateTime sentAt;
  final bool     isRead;

  const MessageModel({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.sentAt,
    this.isRead = false,
  });

  factory MessageModel.fromJson(Map<String, dynamic> j) => MessageModel(
    id:         j['id']?.toString()  ?? '',
    senderId:   j['sender_id']?.toString()   ?? '',
    receiverId: j['receiver_id']?.toString() ?? '',
    content:    j['content']         ?? '',
    sentAt:     DateTime.tryParse(j['sent_at']?.toString() ?? '') ?? DateTime.now(),
    isRead:     j['is_read'] == 1 || j['is_read'] == true,
  );

  bool isMine(String myId) => senderId == myId;

  String get timeDisplay {
    final h = sentAt.hour;
    final m = sentAt.minute.toString().padLeft(2, '0');
    final p = h >= 12 ? 'PM' : 'AM';
    final hr = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    return '$hr:$m $p';
  }
}

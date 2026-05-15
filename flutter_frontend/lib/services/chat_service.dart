// lib/services/chat_service.dart
import '../models/message_model.dart';
import '../constants/api_constants.dart';
import 'api_service.dart';

class ChatService {
  Future<void> sendMessage({required String receiverId, required String content, String? tripId}) async {
    final body = <String, dynamic>{'receiver_id': receiverId, 'content': content};
    if (tripId != null) body['trip_id'] = tripId;
    await ApiService.post(ApiConstants.messages, body);
  }

  Future<List<MessageModel>> getMessages(String otherId) async {
    final r = await ApiService.get('${ApiConstants.messages}/$otherId');
    return (r['data'] as List).map((e) => MessageModel.fromJson(e as Map<String, dynamic>)).toList();
  }
}

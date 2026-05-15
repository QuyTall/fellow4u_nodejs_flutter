// lib/providers/chat_provider.dart
import 'package:flutter/material.dart';
import '../models/message_model.dart';
import '../services/chat_service.dart';

class ChatProvider extends ChangeNotifier {
  final _service = ChatService();

  List<MessageModel> _messages  = [];
  bool               _isSending = false;
  String?            _error;
  String?            _currentOtherId;

  List<MessageModel> get messages  => _messages;
  bool               get isSending => _isSending;

  Future<void> startChat({required String myId, required String otherId}) async {
    _currentOtherId = otherId;
    _messages = [];
    await _fetchMessages(otherId);
  }

  Future<void> _fetchMessages(String otherId) async {
    try {
      _messages = await _service.getMessages(otherId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> sendMessage({required String senderId, required String receiverId, required String content}) async {
    if (content.trim().isEmpty) return;
    _isSending = true; notifyListeners();
    try {
      await _service.sendMessage(receiverId: receiverId, content: content);
      await _fetchMessages(receiverId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isSending = false; notifyListeners();
    }
  }

  void stopChat() { _messages = []; _currentOtherId = null; }
}

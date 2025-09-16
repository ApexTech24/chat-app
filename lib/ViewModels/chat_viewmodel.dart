import 'dart:async';
import 'package:flutter/material.dart';
import '../models/message.dart';
import '../repositories/chat_repository.dart';

class ChatViewModel extends ChangeNotifier {
  final ChatRepository _repo = ChatRepository();
  List<Message> messages = [];
  StreamSubscription? _sub;

  void loadMessages(String roomId) {
    _sub?.cancel();
    _sub = _repo.messagesStream(roomId).listen((data) {
      messages = data;
      notifyListeners();
    });
  }

  Future<void> sendMessage(String roomId, Message msg) async {
    await _repo.sendMessage(roomId, msg);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
import 'dart:async';
import 'package:flutter/material.dart';
import '../models/chat_room.dart';
import '../repositories/chat_repository.dart';

class ChatListViewModel extends ChangeNotifier {
  final ChatRepository _repo = ChatRepository();
  List<ChatRoom> rooms = [];
  StreamSubscription? _sub;

  void loadRooms(String userId) {
    print("🔎 Loading rooms for userId: $userId");
    _sub?.cancel();
    _sub = _repo.roomsStream(userId).listen((data) {
      rooms = data;
      notifyListeners();
    });
  }

  Future<void> createRoom(ChatRoom room) async {
    await _repo.createRoom(room);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
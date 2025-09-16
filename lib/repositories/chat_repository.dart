import '../models/chat_room.dart';
import '../models/message.dart';
import '../services/firestore_service.dart';

class ChatRepository {
  final FirestoreService _service = FirestoreService();

  Future<void> sendMessage(String roomId, Message msg) => _service.sendMessage(roomId, msg);

  Stream<List<Message>> messagesStream(String roomId) => _service.messagesStream(roomId);

  Future<void> createRoom(ChatRoom room) => _service.createRoom(room);

  Stream<List<ChatRoom>> roomsStream(String userId) => _service.roomsStream(userId);
}
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/chat_room.dart';
import '../models/message.dart';

class FirestoreService {
  final _db = FirebaseFirestore.instance;

  /// Send message to Firestore
  Future<void> sendMessage(String roomId, Message msg) async {
    final ref = _db.collection("rooms").doc(roomId).collection("messages").doc(msg.id);
    await ref.set(msg.toJson());
  }

  /// Get real-time message stream
  Stream<List<Message>> messagesStream(String roomId) {
    return _db
        .collection("rooms")
        .doc(roomId)
        .collection("messages")
        .orderBy("timestamp", descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => Message.fromJson(doc.data()))
        .toList());
  }

  /// Create new room
  Future<void> createRoom(ChatRoom room) async {
    await _db.collection("rooms").doc(room.id).set({
      "id": room.id,
      "participants": room.participants,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }

  /// Stream room list
  Stream<List<ChatRoom>> roomsStream(String userId) {
    return _db
        .collection("rooms")
        .where("participants", arrayContains: userId)
        .orderBy("createdAt", descending: true)
        .snapshots()
        .map((snapshot){
      print("📡 Firestore returned ${snapshot.docs.length} rooms");
      return snapshot.docs.map((doc) => ChatRoom.fromJson(doc.data())).toList();
    });
  }
}
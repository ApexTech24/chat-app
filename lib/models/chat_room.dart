import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoom {
  final String id;
  final List<String> participants; // user IDs
  final DateTime createdAt;

  ChatRoom({
    required this.id,
    required this.participants,
    required this.createdAt,
  });

  /*factory ChatRoom.fromJson(Map<String, dynamic> json) {
    return ChatRoom(
      id: json['id'],
      participants: List<String>.from(json['participants']),
      createdAt: DateTime.parse(json['createdAt']),
    );
  }*/
  factory ChatRoom.fromJson(Map<String, dynamic> json) {
    final createdAt = json['createdAt'];
    return ChatRoom(
      id: json['id'],
      participants: List<String>.from(json['participants']),
      createdAt: createdAt is String
          ? DateTime.parse(createdAt)
          : (createdAt as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'participants': participants,
    'createdAt': createdAt.toIso8601String(),
  };
}
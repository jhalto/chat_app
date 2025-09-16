
import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
  final String id;
  final List<String> users;
  final String lastMessage;
  final Timestamp lastMessageTime;

  Chat({
    required this.id,
    required this.users,
    required this.lastMessage,
    required this.lastMessageTime,
  });

  factory Chat.fromMap(Map<String, dynamic> map, String id) {
    return Chat(
      id: id,
      users: List<String>.from(map['users']),
      lastMessage: map['lastMessage'] ?? '',
      lastMessageTime: map['lastMessageTime'] ?? Timestamp.now(),
    );
  }
}
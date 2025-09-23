import 'package:cloud_firestore/cloud_firestore.dart';

class Chat {
  final String chatId;
  final String userId;       // other user ID
  final String userName;     // other user name
  final String userPhoto;    // other user photo
  final String lastMessage;
  final DateTime? lastMessageTime;

  Chat({
    required this.chatId,
    required this.userId,
    required this.userName,
    required this.userPhoto,
    required this.lastMessage,
    this.lastMessageTime,
  });

  factory Chat.fromMap(Map<String, dynamic> map, String chatId) {
    return Chat(
      chatId: chatId,
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? 'Unknown',
      userPhoto: map['userPhoto'] ?? '',
      lastMessage: map['lastMessage'] ?? '',
      lastMessageTime: (map['lastMessageTime'] as Timestamp?)?.toDate(),
    );
  }
}

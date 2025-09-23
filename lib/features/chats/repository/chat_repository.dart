import 'package:chat_app/features/chats/models/message_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepository();
});

class ChatRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? get currentUser => _auth.currentUser;

  Future<Map<String, dynamic>> getCurrentUser() async {
    final user = _auth.currentUser;
    if (user == null) return {};
    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        data['uid'] = doc.id; // add UID to map
        return data;
      } else {
        return {}; // document doesn't exist
      }
    } catch (e) {
      print('Error fetching current user: $e');
      return {};
    }
  }

  Future<void> sendMessage({
    required String senderName,
    required String receiverId,
    required String receiverEmail,
    required String receiverName,
    required String message,
  }) async {
    final Timestamp timestamp = Timestamp.now();
    final String currentUserId = _auth.currentUser!.uid;
    final String currentUserEmail = _auth.currentUser!.email!;
    print(currentUserEmail);
    print(currentUserId);
    print(timestamp);
   
    Message newMassage = Message(
      senderId: currentUserId,
      receiverId: receiverId,
      senderEmail: currentUserEmail,
      receiverEmail: receiverEmail,
      senderName: senderName,
      receiverName: receiverName,
      message: message,
      timestamp: timestamp,
    );

    List<String> ids = [currentUserId, receiverId];
    ids.sort();
    String chatRoomId = ids.join('_');

    await _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection("messages")
        .add(newMassage.toMap());
  }

  Stream<QuerySnapshot> getMessage({required String otherUserId}) {
    final currentUserId = _auth.currentUser!.uid;

    List<String> ids = [currentUserId, otherUserId];
    ids.sort();
    String chatRoomId = ids.join('_');
    return _firestore
        .collection('chat_rooms')
        .doc(chatRoomId)
        .collection('messages')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  // Future<void> getMessage ()async{
  //   _firestore.
  // }
  /// Search users excluding current user - Enhanced version
  Future<List<Map<String, dynamic>>> searchUsers(String query) async {
    if (query.trim().isEmpty) return [];

    try {
      final currentUserId = currentUser!.uid;

      // Search by name (case insensitive)
      final nameQuery = query.toLowerCase();
      final result = await _firestore
          .collection('users')
          .where('name', isGreaterThanOrEqualTo: nameQuery)
          .where('name', isLessThanOrEqualTo: "$nameQuery\uf8ff")
          .limit(20)
          .get();

      return result.docs.where((doc) => doc.id != currentUserId).map((doc) {
        final data = doc.data();
        data['uid'] = doc.id;
        return data;
      }).toList();
    } catch (e) {
      print('Error searching users: $e');
      return [];
    }
  }

  /// Mark messages as read
}

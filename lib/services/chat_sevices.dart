

import 'package:cloud_firestore/cloud_firestore.dart';

class ChatSevices {

   Stream<List<Map<String, dynamic>>> searchUsers(String query) {
  return FirebaseFirestore.instance
      .collection('users')
      .where('name', isGreaterThanOrEqualTo: query)
      .where('name', isLessThanOrEqualTo: '$query\uf8ff')
      .snapshots()
      .map((snapshot) =>
          snapshot.docs.map((doc) => doc.data()).toList());
          
}

}
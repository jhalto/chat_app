import 'package:chat_app/features/chats/repository/chat_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// final chatListProvider = StreamProvider.autoDispose((ref) {
//   final repo = ref.read(chatRepositoryProvider);
//   return repo.getChatList(); // returns Stream<List<Chat>>
// });
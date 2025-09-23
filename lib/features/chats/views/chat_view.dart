import 'package:chat_app/features/chats/viewmodels/chat_viewmodel.dart';
import 'package:chat_app/features/chats/views/chat_details_view.dart';
import 'package:chat_app/features/chats/widgets/custom_chat_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chat_app/features/chats/repository/chat_repository.dart';

class ChatListView extends StatelessWidget {
  const ChatListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomChatAppbar(title: "Chats"),
      body: Consumer(
        builder: (context, ref, child) {
          final vm = ref.watch(chatViewmodelProvider);
           final message = ref.watch(chatViewmodelProvider).message;
          // If searching
          if (vm.searchQuery.isNotEmpty) {
            return _buildSearchResults(context, ref);
          }

          // Otherwise show chat list
          return SizedBox();
        },
      ),
      // : _buildChatList(viewmodel, context, ref, currentUserId),
    );
  }

  Widget _buildSearchResults(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(chatViewmodelProvider);
    if (vm.searchResults.isEmpty) {
      return const Center(child: Text("No users found"));
    }

    return ListView.builder(
      itemCount: vm.searchResults.length,
      itemBuilder: (context, index) {
        final user = vm.searchResults[index];
        return ListTile(
          leading: CircleAvatar(child: const Icon(Icons.person)),
          title: Text(user['name']),
          subtitle: Text(user['email']),
          onTap: () async {
            print(user['email']);
            print(user['name']);
            print(user['uid']);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    ChatDetailView(userName: user['name'],userEmail: user['email'],userId: user['uid'],),
              ),
            );
          },
        );
      },
    );
  }

  // Widget _buildChatList(BuildContext context, WidgetRef ref) {
  //   final vm = ref.watch(chatViewmodelProvider);

  //   if (vm.chats.isEmpty) {
  //     return const Center(child: Text("No chats yet"));
  //   }

  //   return ListView.builder(
  //     itemCount: vm.chats.length,
  //     itemBuilder: (context, index) {
  //       final chat = vm.chats[index];
  //       return ListTile(
  //         leading: const CircleAvatar(child: Icon(Icons.person)),
  //         title: Text(chat.userName,),
  //         subtitle: Text(chat.lastMessage),
  //         onTap: () {
  //           // Navigator.push(
  //           //   context,
  //           //   MaterialPageRoute(
  //           //     builder: (_) => ChatDetailView(
  //           //       chatId: chat.chatId,
  //           //       receiverId: chat.userId,
  //           //       name: chat.userName,
  //           //     ),
  //           //   ),
  //           // );
  //         },
  //       );
  //     },
  //   );
  // }
}

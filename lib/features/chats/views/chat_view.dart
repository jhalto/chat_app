import 'package:chat_app/features/chats/repository/chat_repository.dart';
import 'package:chat_app/features/chats/widgets/custom_chat_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


// Holds the current search results
final searchResultsProvider = StateProvider<List<Map<String, dynamic>>?>((ref) => null);

class ChatView extends ConsumerWidget {
  const ChatView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatStream = ref.watch(chatRepositoryProvider).getChatList();
final results = ref.watch(searchResultsProvider.state).state;

    return Scaffold(
      appBar: const CustomChatAppbar(title: "Chats"),
      body: Column(
        children: [
          Expanded(
            child: searchResults != null
                ? ListView.builder(
                    itemCount: searchResults.length,
                    itemBuilder: (context, index) {
                      final user = searchResults[index];
                      return ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.person)),
                        title: Text(user['name'] ?? "Unknown"),
                        subtitle: Text(user['email'] ?? ""),
                        onTap: () {
                          // Open chat with this user
                        },
                      );
                    },
                  )
                : StreamBuilder(
                    stream: chatStream,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text('Error: ${snapshot.error}'));
                      }

                      final chats = snapshot.data ?? [];

                      if (chats.isEmpty) {
                        return const Center(child: Text("No chats yet"));
                      }

                      return ListView.builder(
                        itemCount: chats.length,
                        itemBuilder: (context, index) {
                          final chat = chats[index];
                          return ListTile(
                            title: Text(chat.users.first ?? "Unknown"),
                            subtitle: Text(chat.lastMessage ?? "No messages"),
                            trailing: Text(
                              chat.lastMessageTime.toDate().toString(),
                              style: const TextStyle(fontSize: 12),
                            ),
                            onTap: () {
                              // open chat details
                            },
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
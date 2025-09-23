import 'package:chat_app/core/const/app_colors.dart';
import 'package:chat_app/features/chats/viewmodels/chat_viewmodel.dart';
import 'package:chat_app/shared/global_widgets/custom_appbar_back.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ChatDetailView extends StatelessWidget {
  final String userEmail;
  final String userId;
  final String userName;
  

  ChatDetailView({
    required this.userId,
    required this.userEmail,
    required this.userName,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbarBack(title: userName),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
          child: Column(
            children: [
              Expanded(
                child: Consumer(
                  builder: (context, ref, child) {
                    final vm = ref.watch(chatViewmodelProvider.notifier);
                     final message = ref.watch(chatViewmodelProvider).message;
              
                    return StreamBuilder(
                      stream: vm.getMessages(userId),
                      builder: (context, AsyncSnapshot snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }
                        if (!snapshot.hasData || snapshot.data.docs.isEmpty) {
                          return const Center(child: Text("No messages yet"));
                        }

                        final messages = snapshot.data.docs;

                        return ListView.builder(
                          reverse: true, // show latest at bottom
                          itemCount: messages.length,
                          itemBuilder: (context, index) {
                            final msg = messages[index].data();
                            final isMe = msg['senderId'] == vm.currentUser?.uid;

                            return Align(
                              alignment: isMe
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  vertical: 4,
                                  horizontal: 8,
                                ),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: isMe
                                      ? AppColors.primaryColor
                                      : Colors.grey[300],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  msg['message'] ?? '',
                                  style: TextStyle(
                                    color: isMe ? Colors.white : Colors.black,
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              Consumer(
                builder: (context, ref, child) {
                  final vm = ref.watch(chatViewmodelProvider.notifier);
                   final message = ref.watch(chatViewmodelProvider).message;
                  return Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: TextEditingController(text: message),
                          onChanged: (value) {
                            vm.updateMessage(value);
                          },
                          decoration: InputDecoration(
                            focusedBorder: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(8),
                              ),
                              borderSide: BorderSide(
                                color: AppColors.primaryColor,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(8),
                              ),
                              borderSide: BorderSide(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          vm.sendMessage(receiverId: userId, receiverEmail: userEmail, receiverName: userName);
                        },
                        icon: Icon(Icons.send),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:chat_app/core/const/app_colors.dart';
import 'package:chat_app/core/const/app_text_style.dart';
import 'package:chat_app/features/chats/repository/chat_repository.dart';
import 'package:chat_app/features/chats/viewmodels/chat_viewmodel.dart';
import 'package:chat_app/services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomChatAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const CustomChatAppbar({super.key, required this.title});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context,) {

    return AppBar(
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppColors.whiteColor,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: SizedBox(
              height: 30,
              child:Consumer(builder: (context, ref, child) {
                final vm = ref.watch(chatViewmodelProvider.notifier);
                return TextField(
                 
                cursorColor: AppColors.primaryColor,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  filled: true,
                  hintText: "Search",
                  hintStyle: bodyMedium,
                  
                  fillColor: AppColors.whiteColor,
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(8)),
                    borderSide: BorderSide(color: Colors.transparent),
                  ),
                ),
                onChanged: (value) async {
                   if(value.isEmpty){
                    vm.clearSearch();
                   }
                    ref.read(chatViewmodelProvider.notifier).updateSearchQuery(value);
                  
                    
                },
              ); 
              },) 
            ),
          ),
        ],
      ),
      flexibleSpace: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primaryColor2, AppColors.primaryColor],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: InkWell(
            onTap: () async {
              await AuthService().signOut();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/login');
              }
            },
            child: const Icon(Icons.logout, color: AppColors.whiteColor),
          ),
        ),
      ],
    );
  }
}

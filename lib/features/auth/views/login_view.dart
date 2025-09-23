import 'package:chat_app/core/const/app_text_style.dart';
import 'package:chat_app/routes/app_routes.dart';
import 'package:chat_app/shared/global_widgets/custom_fullwidth_button.dart';
import 'package:chat_app/features/auth/viewmodels/login_viewmodel.dart';
import 'package:chat_app/features/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/const/app_colors.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
   

    return Scaffold(
      appBar: AppBar(
        title: Text("Login", style: titleExtraLarge),
        automaticallyImplyLeading: false,
        
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100),
            Consumer(
              builder: (context, ref, child) {
                print("email build");
                final emailError = ref.watch(
                  loginViewModelProvider.select((vm) => vm.emailError),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      prefixIcon: const Icon(
                        Icons.email,
                        color: AppColors.primaryColor,
                      ),
                      hint: "Email",
                      onChanged: (value) =>
                          ref.read(loginViewModelProvider).updateEmail(value),
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: 2),
                    if (emailError.isNotEmpty)
                      Text(
                        emailError,
                        style: const TextStyle(color: AppColors.errorTextColor),
                      ),
                  ],
                );
              },
            ),
            SizedBox(height: 20),
            Consumer(
              builder: (context, ref, child) {
                print("password build");
                final passwordError = ref.watch(
                  loginViewModelProvider.select((vm) => vm.passwordError),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      onDone: ref.watch(loginViewModelProvider).isLoading
                      ? null
                      : () async {
                          final success = await ref.read(loginViewModelProvider).login();
                          if (!context.mounted) return;
                          if (success) {
                            Navigator.pushNamed(context, Routes.chatlist);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Login Successful")),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(ref.watch(loginViewModelProvider).error.toString())),
                            );
                          }
                        },
                      prefixIcon: const Icon(
                        Icons.email,
                        color: AppColors.primaryColor,
                      ),
                      hint: "Password",
                      onChanged: (value) =>
                          ref.read(loginViewModelProvider).updatePassword(value),
                      textInputAction: TextInputAction.done,
                    ),
                    SizedBox(height: 2),
                    if ( passwordError.isNotEmpty)
                      Text(
                        passwordError,
                        style: const TextStyle(color: AppColors.errorTextColor),
                      ),
                  ],
                );
              },
            ),

            const SizedBox(height: 20),

            const SizedBox(height: 20),
            Consumer(
              builder: (context, ref, child) {
                final vm = ref.watch(loginViewModelProvider);
                return CustomFullwidthButton(
                  onTap: vm.isLoading
                      ? null
                      : () async {
                          final success = await vm.login();
                          if (!context.mounted) return;
                          if (success) {
                            Navigator.pushNamed(context, Routes.chatlist);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Login Successful")),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(vm.error.toString())),
                            );
                          }
                        },
                  title: vm.isLoading
                      ? SizedBox(
                          height: 23,
                          width: 23,
                          child: const CircularProgressIndicator(),
                        )
                      : const Text("Login", style: buttonTextStyle),
                );
              },
            ),

            const SizedBox(height: 10),
            Divider(color: AppColors.primaryColor),
            const SizedBox(height: 10),
            CustomFullwidthButton(
              onTap: () async {
                Navigator.pushNamed(context, '/signup');
              },
              title: Text("SignUp", style: buttonTextStyle),
            ),
          ],
        ),
      ),
    );
  }
}

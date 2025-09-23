import 'package:chat_app/core/const/app_colors.dart';
import 'package:chat_app/core/const/app_text_style.dart';
import 'package:chat_app/routes/app_routes.dart';
import 'package:chat_app/shared/global_widgets/custom_back_button.dart';
import 'package:chat_app/shared/global_widgets/custom_fullwidth_button.dart';
import 'package:chat_app/features/auth/viewmodels/signup_viewmodel.dart';
import 'package:chat_app/features/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        automaticallyImplyLeading: false,
        leading: CustomBackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Consumer(
              builder: (context, ref, child) {
                print("name build");
                final nameError = ref.watch(
                  signupViewModelProvider.select((vm) => vm.nameError),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      prefixIcon: const Icon(
                        Icons.email,
                        color: AppColors.primaryColor,
                      ),
                      hint: "Name",
                      onChanged: (value) =>
                          ref.read(signupViewModelProvider).updateName(value),
                      textInputAction: TextInputAction.next,
                    ),
                    SizedBox(height: 2),
                    if (nameError.isNotEmpty)
                      Text(
                        nameError,
                        style: const TextStyle(color: AppColors.errorTextColor),
                      ),
                  ],
                );
              },
            ),
            SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                print("email build");
                final emailError = ref.watch(
                  signupViewModelProvider.select((vm) => vm.emailError),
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
                          ref.read(signupViewModelProvider).updateEmail(value),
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

            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, child) {
                print("password build");
                final passwordError = ref.watch(
                  signupViewModelProvider.select((vm) => vm.passwordError),
                );
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextField(
                      onDone:ref.watch(signupViewModelProvider).isLoading
                      ? null
                      : () async {
                          final success = await ref.read(signupViewModelProvider).register();
                          if (!context.mounted) return;
                          if (ref.watch(signupViewModelProvider).error.isNotEmpty) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(SnackBar(content: Text(ref.watch(signupViewModelProvider).error)));
                          }
                          if (success && context.mounted) {
                            Navigator.pushReplacementNamed(
                              context,
                              Routes.login,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Registration Successful"),
                              ),
                            );
                          }
                        },
                      prefixIcon: const Icon(
                        Icons.password,
                        color: AppColors.primaryColor,
                      ),
                      hint: "Password",
                      onChanged: (value) => ref
                          .read(signupViewModelProvider)
                          .updatePassword(value),
                      textInputAction: TextInputAction.done,
                    ),
                    SizedBox(height: 2),
                    if (passwordError.isNotEmpty)
                      Text(
                        passwordError,
                        style: const TextStyle(color: AppColors.errorTextColor),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            Consumer(
              builder: (context, ref, child) {
                final vm = ref.watch(signupViewModelProvider);

                return CustomFullwidthButton(
                  onTap: vm.isLoading
                      ? null
                      : () async {
                          final success = await vm.register();
                          if (!context.mounted) return;
                          if (vm.error.isNotEmpty) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(SnackBar(content: Text(vm.error)));
                          }
                          if (success && context.mounted) {
                            Navigator.pushReplacementNamed(
                              context,
                              Routes.login,
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Registration Successful"),
                              ),
                            );
                          }
                        },
                  title: vm.isLoading
                      ? SizedBox(
                          height: 23,
                          width: 23,
                          child: const CircularProgressIndicator(),
                        )
                      : const Text("Sign Up", style: buttonTextStyle),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

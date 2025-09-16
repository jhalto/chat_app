import 'package:chat_app/core/const/app_text_style.dart';
import 'package:chat_app/routes/app_routes.dart';
import 'package:chat_app/shared/global_widgets/custom_back_button.dart';
import 'package:chat_app/shared/global_widgets/custom_fullwidth_button.dart';
import 'package:chat_app/features/auth/viewmodels/signup_viewmodel.dart';
import 'package:chat_app/features/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupView extends ConsumerWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(signupViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Register"),
        automaticallyImplyLeading: false,
        leading: CustomBackButton(
      
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              hint: "Name",
              onChanged: vm.updateName,
            ),
            if (vm.nameError.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  vm.nameError,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
              SizedBox(height: 16,),
            CustomTextField(
              hint: "Email",
              onChanged: vm.updateEmail,
            ),
            if (vm.emailError.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  vm.emailError,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 16),
            CustomTextField(
              hint: "Password",
              onChanged: (val) => vm.updatePassword(val),
            ),
            if ( vm.passwordError.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  vm.passwordError,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 20),
            CustomFullwidthButton(
              onTap: vm.isLoading
                  ? null
                  : () async {
                      final success = await vm.register();
                      if(!context.mounted)return;
                      if ( vm.error.isNotEmpty) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(vm.error!)));
                      }
                      if (success && context.mounted) {
                        Navigator.pushReplacementNamed(context, Routes.login);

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
            ),
          ],
        ),
      ),
    );
  }
}

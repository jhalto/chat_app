import 'package:chat_app/core/const/app_text_style.dart';
import 'package:chat_app/routes/app_routes.dart';
import 'package:chat_app/shared/global_widgets/custom_fullwidth_button.dart';
import 'package:chat_app/features/auth/viewmodels/login_viewmodel.dart';
import 'package:chat_app/features/auth/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/const/app_colors.dart';

class LoginView extends ConsumerWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(loginViewModelProvider);
    // final translation = ref.watch(translationProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text("Login", style: titleExtraLarge),
        automaticallyImplyLeading: false,
        actions: [
          // Padding(
          //   padding: EdgeInsetsGeometry.only(right: 10),
          //   child: InkWell(
          //     borderRadius: BorderRadius.all(Radius.circular(8)),
          //     onTap: () {
          //       if (translation.appLocale.languageCode == 'en') {
          //         ref
          //             .read(translationProvider)
          //             .changeLanguage(const Locale('bn'));
          //       } else {
          //         ref
          //             .read(translationProvider)
          //             .changeLanguage(const Locale('en'));
          //       }
          //     },
          //     child: Ink(
          //       padding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.all(Radius.circular(10)),
          //         color: AppColors.primaryColor,
          //       ),
          //       child: Text(
          //         AppLocalizations.of(context)!.languageType,
          //         style: bodyMediumWhite,
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 100),

            CustomTextField(
              prefixIcon: Icon(Icons.phone),
              hint: "email",
              onChanged: (val) => vm.updateEmail(val),
            ),
            if (vm.emailError != null && vm.emailError!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  vm.emailError!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 20),
            CustomTextField(
              prefixIcon: Icon(Icons.password),
              hint: "Password",
              onChanged: (val) => vm.updatePassword(val),
            ),
            if (vm.passwordError != null && vm.passwordError!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  vm.passwordError!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 20),

            CustomFullwidthButton(
              onTap: vm.isLoading
                  ? null
                  : () async {

                      final success = await vm.login();
                      if (!context.mounted) return;
                      if (success) {
                        
                        Navigator.pushNamed(context, Routes.chatlist );
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Login Successful")),
                        );
                      } else{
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

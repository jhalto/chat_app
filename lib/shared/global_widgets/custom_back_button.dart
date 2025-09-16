import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/const/app_colors.dart';

class CustomBackButton extends StatelessWidget {
  final VoidCallback? onPressed; // Optional custom action

  const CustomBackButton({super.key, this.onPressed});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {

        FocusScope.of(context).unfocus();
        if (onPressed != null) {
          onPressed!(); // Run custom cleanup
        } else {
          Navigator.pop(context); // Default behavior
        }
        FocusScope.of(context).unfocus();
      },
      customBorder: const CircleBorder(), // Match the shape
      splashColor: AppColors.blackColor.withAlpha(2),
      child: Padding(
        padding: const EdgeInsets.all(6.0), // Increase tap area
        child: Icon(
          CupertinoIcons.back,
          color: AppColors.blackColor,
        ),
      ),
    );
  }
}

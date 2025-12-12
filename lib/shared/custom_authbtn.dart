import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import 'custom_text.dart';

class CustomAuthBtn extends StatelessWidget {
  final String text;
  final Function() onPressed;

  const CustomAuthBtn({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          enableFeedback: false,
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(
              color: AppColors.secondaryColor,
              width: 2,
            ),
          ),
        ),
        onPressed: onPressed,
        child: const CustomText(
          text: "Sign Up",
          color: AppColors.secondaryColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

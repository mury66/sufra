// dart
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hungry/shared/custom_tff.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/custom_authbtn.dart';
import '../../../shared/custom_text.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailController = TextEditingController();
    TextEditingController passwordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              const Gap(100),
              Center(child: AppStrings.logo),
              const CustomText(
                text: "Best Offers Awaits You!!",
                color: Colors.white,
                fontWeight: FontWeight.normal,
              ),
              const Gap(100),
              CustomTxtFF(
                controller: emailController,
                hintText: "Email",
                prefixIcon: Icons.email,
                validator: AppValidators.validateEmail,
              ),
              const Gap(20),
              CustomTxtFF(
                controller: passwordController,
                hintText: "Password",
                isPassword: true,
                prefixIcon: Icons.lock,
                validator: AppValidators.validatePassword,
              ),
              const Gap(40),
              CustomAuthBtn(
                text: "Login",
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    // Perform login action
                  }
                },
              )



            ],
          ),
        ),
      ),
    );
  }
}

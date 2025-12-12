import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/utils/validators.dart';
import '../../../shared/custom_authbtn.dart';
import '../../../shared/custom_text.dart';
import '../../../shared/custom_tff.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController _nameController = TextEditingController();
    TextEditingController _emailController = TextEditingController();
    TextEditingController _phoneController = TextEditingController();
    TextEditingController _passwordController = TextEditingController();
    TextEditingController _rePasswordController = TextEditingController();
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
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
                  controller: _nameController,
                  hintText: "Name",
                  prefixIcon: Icons.person,
                  validator: AppValidators.validateUsername,
                ),
                const Gap(20),
                CustomTxtFF(
                  controller: _emailController,
                  hintText: "Email",
                  prefixIcon: Icons.email,
                  validator: AppValidators.validateEmail,
                ),
                const Gap(20),
                CustomTxtFF(
                  controller: _phoneController,
                  hintText: "Phone Number",
                  prefixIcon: Icons.phone,
                  validator: AppValidators.validateEmail,
                ),
                const Gap(20),
                CustomTxtFF(
                  controller: _passwordController,
                  hintText: "Password",
                  isPassword: true,
                  prefixIcon: Icons.lock,
                  validator: AppValidators.validatePassword,
                ),
                const Gap(20),
                CustomTxtFF(
                  controller: _rePasswordController,
                  hintText: "Password",
                  isPassword: true,
                  prefixIcon: Icons.lock,
                  validator: (value) => AppValidators.validateConfirmPassword(value, _passwordController.text),
                ),
                const Gap(40),
                CustomAuthBtn(
                  text: "Sign Up",
                  onPressed: (){
                    if (formKey.currentState!.validate()) {
                      print("success SignUp");
                    }
                  },

                )
            
            
            
              ],
            ),
          ),
        ),
      ),

    );
  }
}

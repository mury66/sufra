import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class CustomTxtFF extends StatefulWidget {
  final String? hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool isPassword;
  final bool initialObscure;
  final String? Function(String?)? validator;
  final TextEditingController? controller;

  const CustomTxtFF({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.controller,
    this.isPassword = false,
    this.initialObscure = false,

  });

  @override
  State<CustomTxtFF> createState() => _CustomTxtFFState();
}

class _CustomTxtFFState extends State<CustomTxtFF> {
  late bool obscure;

  @override
  void initState() {
    super.initState();
    obscure = widget.initialObscure;
  }

  void toggleObscure() {
    setState(() {
      obscure = !obscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      validator: widget.validator,
      obscureText: widget.isPassword ? obscure : false,
      cursorColor: AppColors.primaryColor,
      decoration: InputDecoration(
        errorStyle: const TextStyle(color: AppColors.errorColor, fontWeight: FontWeight.bold,fontSize: 14),
        filled: true,

        fillColor: AppColors.secondaryColor,
        hintText: widget.hintText,
        hintStyle: const TextStyle(color: Colors.grey),

        // Prefix icon
        prefixIcon: widget.prefixIcon == null
            ? null
            : Icon(widget.prefixIcon, color: AppColors.primaryColor),

        suffixIcon: widget.isPassword
            ? IconButton(
                onPressed: () => toggleObscure(),
                icon: Icon(
                  widget.suffixIcon ??
                      (obscure
                          ? CupertinoIcons.eye_fill
                          : CupertinoIcons.eye_slash_fill),
                  color: AppColors.primaryColor,
                ),
              )
            : (widget.suffixIcon != null
                  ? Icon(widget.suffixIcon, color: AppColors.primaryColor)
                  : null),

        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.secondaryColor, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.secondaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondaryColor, width: 2),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondaryColor, width: 2),
        ),
      ),
    );
  }
}

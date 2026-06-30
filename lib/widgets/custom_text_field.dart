import 'package:flutter/material.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool obscureText;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final Widget? prefixIcon;
  final Widget? suffixIcon;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      cursorColor: AppColors.primaryText,
      validator: validator,
      style: AppTextStyles.bodyMedium().copyWith(
        fontFamily: 'SF Pro Display',
        fontSize: 16,
      ),
      decoration: InputDecoration(
        isDense: true,
        labelText: label,
        hintText: label,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        labelStyle: AppTextStyles.labelMedium().copyWith(
          fontFamily: 'SF Pro Display',
          fontSize: 16,
        ),
        hintStyle: AppTextStyles.labelMedium().copyWith(
          fontFamily: 'SF Pro Display',
          fontSize: 16,
        ),
        errorStyle: AppTextStyles.bodyMedium().copyWith(
          fontFamily: 'SF Pro Display',
          color: AppColors.error,
          fontSize: 14,
        ),

        contentPadding:
        const EdgeInsetsDirectional.fromSTEB(20, 16.5, 20, 16.5),

        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.black20, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.primaryText, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.error, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.error, width: 1),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
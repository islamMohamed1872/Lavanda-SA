import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_textstyles.dart';


class AddressTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final TextInputType keyboardType;
  final TextInputAction inputAction;
  final TextCapitalization textCapitalization;
  final String? Function(String?)? validator;
  final bool obscureText;

  const AddressTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.inputAction = TextInputAction.next,
    this.textCapitalization = TextCapitalization.sentences,
    this.validator,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 0),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        textInputAction: inputAction,
        textCapitalization: textCapitalization,
        obscureText: obscureText,
        cursorColor: AppColors.primaryText,
        validator: validator,
        style: AppTextStyles.bodyMedium().copyWith(
          fontFamily: 'SF Pro Display',
          fontSize: 16,
          letterSpacing: 0,
        ),
        decoration: InputDecoration(
          isDense: true,

          /// Labels
          labelText: label.tr(),
          labelStyle: AppTextStyles.labelMedium().copyWith(
            fontFamily: 'SF Pro Display',
            fontSize: 16,
            letterSpacing: 0,
          ),

          /// Hint
          hintText: hint.tr(),
          hintStyle: AppTextStyles.labelMedium().copyWith(
            fontFamily: 'SF Pro Display',
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),

          /// Error
          errorStyle: AppTextStyles.bodyMedium().copyWith(
            fontFamily: 'SF Pro Display',
            fontSize: 14,
            color: AppColors.error,
          ),

          /// Padding
          contentPadding: const EdgeInsetsDirectional.fromSTEB(
            20,
            16.5,
            20,
            16.5,
          ),

          /// Borders (EXACT FlutterFlow style)
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.black20,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.primaryText,
              width: 1,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.error,
              width: 1,
            ),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.error,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}

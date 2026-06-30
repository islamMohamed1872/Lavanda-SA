import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_textstyles.dart';

class ProfileTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final bool readOnly;
  final TextInputAction action;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;

  const ProfileTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.readOnly = false,
    this.action = TextInputAction.next,
    this.keyboardType = TextInputType.text,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
      child: TextFormField(
        controller: controller,
        readOnly: readOnly,
        autofocus: false,
        textCapitalization: TextCapitalization.sentences,
        textInputAction: action,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          isDense: true,

          /// 🏷 Label
          labelText: label.tr(),
          labelStyle: AppTextStyles.labelMedium().copyWith(
            fontFamily: 'SF Pro Display',
            fontSize: 16,
          ),

          /// 💡 Hint
          hintText: hint.tr(),
          hintStyle: AppTextStyles.labelMedium().copyWith(
            fontFamily: 'SF Pro Display',
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),

          /// ❗ Error text
          errorStyle: AppTextStyles.bodyMedium().copyWith(
            fontFamily: 'SF Pro Display',
            color: AppColors.error,
            fontSize: 14,
          ),

          /// 🟦 Enabled border
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.black20,
              width: 1,
            ),
          ),

          /// 🟦 Focused border
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.primaryText,
              width: 1,
            ),
          ),

          /// 🔴 Error border
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.error,
              width: 1,
            ),
          ),

          /// 🔴 Focused error border
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(
              color: AppColors.error,
              width: 1,
            ),
          ),

          /// 📐 Padding
          contentPadding: const EdgeInsetsDirectional.fromSTEB(
            20,
            16.5,
            20,
            16.5,
          ),

          /// 🎨 Read-only background
          filled: readOnly,
          fillColor: readOnly ? AppColors.black10 : null,
        ),

        /// ✍️ Text style
        style: AppTextStyles.bodyMedium().copyWith(
          fontFamily: 'SF Pro Display',
          fontSize: 16,
        ),

        cursorColor: AppColors.primaryText,
      ),
    );
  }
}

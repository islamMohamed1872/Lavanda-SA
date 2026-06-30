import 'package:flutter/material.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';

import 'custom_circular_progress_indicator.dart';

class MainButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double height;
  final double? width;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final bool? isLoading;

  const MainButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 52,
    this.borderRadius = 12,
    this.backgroundColor,
    this.textColor,
    this.width, this.textStyle, this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width??double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: backgroundColor ?? AppColors.primary,
          foregroundColor: textColor ?? Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: isLoading == true
            ? const CustomCircularProgressIndicator(color: Colors.white,)
            : Text(
          text,
          style:textStyle?? AppTextStyles.bodyMedium().copyWith(
            fontFamily: 'SF Pro Display',
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textColor ?? Colors.white,
          ),
        ),
      ),
    );
  }
}
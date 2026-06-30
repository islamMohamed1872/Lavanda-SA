import 'package:flutter/material.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';

import 'custom_circular_progress_indicator.dart';

class OutlinedMainButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final double height;
  final double? width;
  final double borderRadius;
  final Color? borderColor;
  final Color? textColor;
  final TextStyle? textStyle;
  final bool? isLoading;

  const OutlinedMainButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.height = 52,
    this.width,
    this.borderRadius = 12,
    this.borderColor,
    this.textColor,
    this.textStyle,
    this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveColor =
        textColor ?? borderColor ?? AppColors.primary;

    return SizedBox(
      height: height,
      width: width ?? double.infinity,
      child: OutlinedButton(
        onPressed: isLoading == true ? null : onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          side: BorderSide(
            color: borderColor ?? AppColors.primary,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        child: isLoading == true
            ? CustomCircularProgressIndicator(
          color: effectiveColor,
        )
            : Text(
          text,
          style: textStyle ??
              AppTextStyles.bodyMedium().copyWith(
                fontFamily: 'SF Pro Display',
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: effectiveColor,
              ),
        ),
      ),
    );
  }
}

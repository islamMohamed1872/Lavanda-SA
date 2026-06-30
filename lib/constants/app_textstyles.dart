import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lavanda/constants/app_colors.dart';

class AppTextStyles {
  static TextStyle displayLarge({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 64.0,
      );
  static TextStyle displayMediumFamily({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 44.0,
      );
  static TextStyle displaySmall({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 36.0,
      );
  static TextStyle headlineLarge({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 32.0,
      );
  static TextStyle headlineMediumFamily({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 28.0,
      );
  static TextStyle headlineSmall({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 24.0,
      );
  static TextStyle titleLarge({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 20.0,
      );
  static TextStyle titleMedium({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 18.0,
      );
  static TextStyle titleSmall({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.w600,
        fontSize: 16.0,
      );
  static TextStyle labelLarge({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 16.0,
      );
  static TextStyle labelMedium({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  static TextStyle labelSmall({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.secondaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
  static TextStyle bodyLarge({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 16.0,
      );
  static TextStyle bodyMedium({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 14.0,
      );
  static TextStyle bodySmall({Color? color}) =>
      TextStyle(
        fontFamily: 'SF Pro Display',
        color: color??AppColors.primaryText,
        fontWeight: FontWeight.normal,
        fontSize: 12.0,
      );
}

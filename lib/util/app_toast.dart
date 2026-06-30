import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:lavanda/constants/app_colors.dart';

class AppToast {
  static void show({required String message, bool? isError}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.TOP,
      backgroundColor:isError ==null? Colors.black: isError ? AppColors.error : AppColors.success,
      textColor: Colors.white,
      fontSize: 14,
    );
  }
}
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppDivider extends StatelessWidget {
  final double? thickness;
  const AppDivider({super.key, this.thickness});

  @override
  Widget build(BuildContext context) {
    return Divider(thickness:thickness?? 10, color: AppColors.lightGray);
  }
}

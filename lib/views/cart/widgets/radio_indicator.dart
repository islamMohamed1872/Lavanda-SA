import 'package:flutter/material.dart';

import '../../../constants/app_colors.dart';

class RadioIndicator extends StatelessWidget {
  final bool selected;
  const RadioIndicator({required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? AppColors.primary : AppColors.black20,
        ),
      ),
      alignment: Alignment.center,
      child: selected
          ? Container(
        width: 14,
        height: 14,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.primary,
        ),
      )
          : null,
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_textstyles.dart';

class ProfileItem extends StatelessWidget {
  final String icon;
  final String title;
  final VoidCallback onTap;
  final bool showDivider;

  const ProfileItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.showDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(
              12, 16, 12, 16,
            ),
            color: Colors.white,
            child: Row(
              children: [
                SvgPicture.asset(
                  icon,
                  width: 24,
                  height: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.bodyMedium().copyWith(
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                ),
                SvgPicture.asset(
                  'assets/images/arrow-right.svg',
                  width: 16,
                  height: 16,
                ),
              ],
            ),
          ),
          if (showDivider)
            Divider(
              height: 1,
              thickness: 1,
              indent: 12,
              endIndent: 12,
              color: AppColors.lightGray,
            ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';

class MyProfileAppbar extends StatelessWidget {
  final bool isBack;
  final bool isEdit;
  final String title;
  const MyProfileAppbar({super.key, required this.isBack, required this.title, required this.isEdit});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: AppColors.primaryBackground),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 16.0, 12.0, 16.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 8,
          children: [
            if (isBack)
              InkWell(
                onTap: () async {
                  context.pop();
                },
                child: Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    color: AppColors.black10,
                    shape: BoxShape.circle,
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(0.0),
                    child: SvgPicture.asset(
                      'assets/images/arrow-left.svg',
                      width: 24.0,
                      height: 24.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              style: AppTextStyles.bodyMedium().copyWith(
                fontFamily: 'SF Pro Display',
                fontSize: 22.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.bold,
                height: 1.5,
              ),
            ),
            Builder(
              builder: (context) {
                if (isEdit == true) {
                  return InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      context.push("/edit-profile");
                    },
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: SvgPicture.asset(
                        'assets/images/edit.svg',
                        width: 24.0,
                        height: 24.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                } else {
                  return Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(),
                  );
                }
              },
            ),
          ]
        ),
      ),
    );
  }
}

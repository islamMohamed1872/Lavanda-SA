import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';

class NoItemsComponent extends StatelessWidget {
  const NoItemsComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 140.0,
              height: 140.0,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                shape: BoxShape.circle,
              ),
              alignment: AlignmentDirectional(0.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(0.0),
                child: Image.asset(
                  'assets/images/No_cart_yet.png',
                  width: 84.0,
                  height: 84.0,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 8.0),
              child: Text("empty_cart".tr(),
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium().copyWith(
                  fontFamily: 'SF Pro Display',
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  height: 1.5,
                ),
              ),
            ),
            Text("add_item_first".tr(),
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMedium().copyWith(
                fontFamily: 'SF Pro Display',
                fontSize: 17.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

}

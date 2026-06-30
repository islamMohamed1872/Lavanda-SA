import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/widgets/main_button.dart';

class CartDeleteWidget extends StatelessWidget {
  final GestureTapCallback? onTapYes;
  const CartDeleteWidget({super.key, this.onTapYes});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.primaryBackground,
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.0, 30.0, 20.0, 30.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 24,
              children: [
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                    EdgeInsetsDirectional.fromSTEB(32.0, 0.0, 32.0, 0.0),
                    child: Text("delete_confirmation".tr(),
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodyMedium().copyWith(
                        fontFamily: 'SF Pro Display',
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                        height: 1.5,
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  spacing: 20,
                  children: [
                    Expanded(
                      child: MainButton(
                        onPressed: () async {
                          context.pop();
                        },
                        text: "no".tr()
                      ),
                    ),
                    Expanded(
                      child: MainButton(
                        onPressed: onTapYes,
                        text: "yes".tr(),
                      ),
                    ),
                  ]
                ),
              ]
            ),
          ),
        ),
      ),
    );
  }

}

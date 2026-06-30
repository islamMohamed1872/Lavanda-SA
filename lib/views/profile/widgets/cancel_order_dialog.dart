import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/widgets/main_button.dart';
import 'package:lavanda/widgets/main_outlined_button.dart';

class CancelOrderDialog extends StatelessWidget {
  final VoidCallback onTapYes;
  const CancelOrderDialog({super.key, required this.onTapYes});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit,ProfileStates>(
      builder: (context,state) {
        return Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
            child: Container(
              width: () {
                if (MediaQuery.sizeOf(context).width < 479.0) {
                  return (MediaQuery.sizeOf(context).width - 24);
                } else if (MediaQuery.sizeOf(context).width < 767.0) {
                  return 428.0;
                } else if (MediaQuery.sizeOf(context).width < 991.0) {
                  return 428.0;
                } else {
                  return 428.0;
                }
              }(),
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
                        child: Text( "confirm_cancel".tr(),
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
                          child: OutlinedMainButton(
                            onPressed: () async {
                              context.pop();
                            },
                            text: "no".tr(),
                          ),
                        ),
                        Expanded(
                          child: MainButton(
                            isLoading: state is CancelOrderLoadingState,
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
      },
      listener: (context, state) {
        if(state is CancelOrderSuccessState){
          final cubit = ProfileCubit.get(context);
          cubit.ordersPagingController.refresh();
          context.push("/my-orders");
        }
      },
    );
  }
}

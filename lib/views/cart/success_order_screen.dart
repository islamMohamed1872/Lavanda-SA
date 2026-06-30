import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/widgets/main_button.dart';
import 'package:lottie/lottie.dart';

class SuccessOrderScreen extends StatelessWidget {
  final String orderStatus;
  final String orderId;
  final bool successPayment;
  const SuccessOrderScreen({super.key, required this.orderStatus, required this.orderId, required this.successPayment});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (didPop, result) => false,
      child: Scaffold(
        backgroundColor: AppColors.lightGray,
        body: SafeArea(
          top: true,
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset(
                  'assets/lottie/5CeJyXS8q8.json',
                  width: 194.0,
                  height: 194.0,
                  fit: BoxFit.contain,
                  animate: true,
                ),
                Padding(
                  padding:
                  EdgeInsetsDirectional.fromSTEB(0.0, 32.0, 0.0, 0.0),
                  child: Text(orderStatus=="pending"&&!successPayment?"success_order_fail_payment".tr() : "success_order".tr(),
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
                if(orderStatus=="pending" && !successPayment)
                Padding(
                  padding:
                  EdgeInsetsDirectional.fromSTEB(0.0, 10.0, 0.0,20.0),
                  child: Text("you_can_try_pay_again".tr(),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.labelLarge().copyWith(
                      fontFamily: 'SF Pro Display',
                      fontSize: 18.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                       height: 1.5,
                    ),
                  ),
                ),
                Padding(
                  padding:
                  EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                  child: RichText(
                    textScaler: MediaQuery.of(context).textScaler,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "status".tr(),
                          style: AppTextStyles.bodyMedium()
                              .copyWith(
                            fontFamily: 'SF Pro Display',
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        TextSpan(
                          text: " ${orderStatus.toUpperCase()}",
                          style: AppTextStyles.bodyMedium()
                              .copyWith(
                            fontFamily: 'SF Pro Display',
                            color: () {
                              if ('pending' ==
                                  orderStatus) {
                                return Color(0xFFD99B0C);
                              } else if ('cancelled' ==
                                  orderStatus) {
                                return Color(0xFFFC0A15);
                              } else if ('processing' ==
                                  orderStatus) {
                                return Color(0xFFB963BE);
                              } else if ('refunded' ==
                                  orderStatus) {
                                return Color(0xFF696969);
                              } else if ('on-hold' ==
                                  orderStatus) {
                                return Color(0xFF384AA7);
                              } else if ('failed' ==
                                  orderStatus) {
                                return Color(0xFFFC0A15);
                              } else {
                                return Color(0xFF04B155);
                              }
                            }(),
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                      style: AppTextStyles.bodyMedium().copyWith(
                        fontFamily: 'SF Pro Display',
                        fontSize: 18.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                RichText(
                  textScaler: MediaQuery.of(context).textScaler,
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: "order_id".tr(),
                        style:AppTextStyles.bodyMedium().copyWith(
                          fontFamily: 'SF Pro Display',
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                             height: 1.5,
                        ),
                      ),
                      TextSpan(
                        text: " $orderId",
                        style: TextStyle(
                          fontFamily: 'SF Pro Display',
                          color: AppColors.primaryText,
                          fontWeight: FontWeight.w600,
                          fontSize: 18.0,
                          height: 1.5,
                        ),
                      )
                    ],
                    style: AppTextStyles.bodyMedium().copyWith(
                      fontFamily: 'SF Pro Display',
                      fontSize: 18.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                       height: 1.5,
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),
                Padding(
                  padding:
                  EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 39.0),
                  child: Text("thanks_for_order".tr(),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium().copyWith(
                      fontFamily: 'SF Pro Display',
                      fontSize: 17.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                       height: 1.5,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.symmetric(horizontal: 25.0),
                  child: MainButton(
                    onPressed: () async {
                      HomeCubit.get(context).changeNavBarIndex(3);
                      ProfileCubit.get(context).initOrdersPaging();
                      ProfileCubit.get(context).ordersPagingController.refresh();
                      context.go("/my-orders");
                    },
                    text: "view_order".tr(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

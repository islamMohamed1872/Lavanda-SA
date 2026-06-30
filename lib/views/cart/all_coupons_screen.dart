import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/cart/cart_states.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/cart/widgets/no_coupons_component.dart';
import 'package:lavanda/widgets/main_button.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../constants/app_textstyles.dart';
import '../../util/util.dart';

class AllCouponsScreen extends StatelessWidget {
  const AllCouponsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child:
      BlocConsumer<CartCubit,CartStates>(
        builder: (context,state) {
          final cubit = CartCubit.get(context);
          return Column(
            children: [
              CustomAppBar(isBack: true,title: "my_coupon".tr(),),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    12.0,
                    0,
                    12.0,
                  ),
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  children: [
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          12.0, 0.0, 12.0, 0.0),
                      child: Text("have_coupon_code".tr(),
                        textAlign: TextAlign.start,
                        style: AppTextStyles
                            .bodyMedium().copyWith(
                          fontFamily: 'SF Pro Display',
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          height: 1.5,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          12.0, 8.0, 12.0, 0.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        spacing: 8,
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: cubit.couponController,
                              autofocus: false,
                              textInputAction: TextInputAction.done,
                              obscureText: false,
                              decoration: InputDecoration(
                                isDense: true,
                                labelStyle:
                                AppTextStyles
                                    .labelMedium().copyWith(
                                  fontFamily:
                                  'SF Pro Display',
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                        ),
                                hintText: "enter_coupon".tr(),
                                hintStyle: AppTextStyles
                                    .labelMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                        ),
                                errorStyle: AppTextStyles
                                    .bodyMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  color: AppColors.error,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 0.0,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(16.0),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 0.0,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(16.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 0.0,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(16.0),
                                ),
                                focusedErrorBorder:
                                OutlineInputBorder(
                                  borderSide: BorderSide(
                                    color: Color(0x00000000),
                                    width: 0.0,
                                  ),
                                  borderRadius:
                                  BorderRadius.circular(16.0),
                                ),
                                filled: true,
                                fillColor:AppColors.lightGray,
                                contentPadding:
                                EdgeInsetsDirectional.fromSTEB(
                                    16.0, 20.0, 16.0, 20.0),
                              ),
                              style: AppTextStyles
                                  .bodyMedium()
                                  .copyWith(
                                fontFamily: 'SF Pro Display',
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                    ),
                              cursorColor: AppColors.primaryText,
                            ),
                          ),
                          MainButton(
                            width: 90.w,
                            isLoading: state is ApplyCouponLoadingState|| state is GetCartLoadingState,
                            textStyle: AppTextStyles
                                .titleSmall()
                                .copyWith(
                              fontFamily:
                              'SF Pro Display',
                              color: Colors.white,
                              fontSize: 18.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                            ),
                            onPressed: () async {
                              print(cubit.couponsList.indexWhere((e)=>e.code==cubit.couponController.text));
                              print(cubit.couponsList[1].amount);
                              if(cubit.couponController.text.isNotEmpty&&state is !ApplyCouponLoadingState){
                                cubit.applyCoupon(index: cubit.couponsList.indexWhere((e)=>e.code==cubit.couponController.text));
                              }
                            },
                            text: "apply".tr(),
                          ),
                        ]
                      ),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          12.0, 20.0, 12.0, 10.0),
                      child: Text("promo_code".tr(),
                        textAlign: TextAlign.start,
                        style: AppTextStyles
                            .bodyMedium().copyWith(
                          fontFamily: 'SF Pro Display',
                          fontSize: 18.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          height: 1.5,
                        ),
                      ),
                    ),
                    Builder(
                      builder: (context) {
                        final isLoading = cubit.state is GetCouponsLoadingState;

                        final couponsList = cubit.couponsList
                            .where((e) => checkExpire(e.dateExpires) == false)
                            .toList();

                        return Skeletonizer(
                          enabled: isLoading,
                          child: couponsList.isEmpty && !isLoading
                              ? SizedBox(
                            width: MediaQuery.sizeOf(context).width,
                            height: MediaQuery.sizeOf(context).height * 0.6,
                            child: NoCouponsComponent(),
                          )
                              : Column(
                            mainAxisSize: MainAxisSize.max,
                            spacing: 8,
                            children: List.generate(
                              isLoading ? 5 : couponsList.length,
                                  (index) {
                                if (isLoading) {
                                  return _couponSkeletonItem();
                                }

                                final couponsListItem = couponsList[index];

                                return Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  child: InkWell(
                                    onTap: () async {
                                      cubit.couponController.text = couponsListItem.code;
                                      await Clipboard.setData(
                                        ClipboardData(text: couponsListItem.code),
                                      );
                                      AppToast.show(message:"coupon_copied_successfully".tr());
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: AppColors.lightGray,
                                        borderRadius: BorderRadius.circular(12.0),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(20.0),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Text(
                                                couponsListItem.code,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),
                                            SvgPicture.asset(
                                              'assets/images/Copy.svg',
                                              width: 27,
                                              height: 24,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

            ],
          );
        },
        listener: (context, state) {
          if(state is ApplyCouponSuccessState){
            context.pop();
          }
        },
      )
      ),
    );
  }
  Widget _couponSkeletonItem() {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.lightGray,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Container(
                height: 16,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 27,
              height: 24,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ],
        ),
      ),
    );
  }

}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/cart/widgets/payment_image_widget.dart';
import 'package:lavanda/widgets/custom_circular_progress_indicator.dart';
import 'package:lavanda/widgets/main_button.dart';

import '../../../util/util.dart';

class PayForOrderScreen extends StatelessWidget {
  final int index;
  const PayForOrderScreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit,ProfileStates>(
      builder: (context,state) {
        final cubit =ProfileCubit.get(context);
        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          body: SafeArea(
            top: true,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.lightGray,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomAppBar(isBack: true,title: "pay_for_order".tr(),),
                      Expanded(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Builder(
                                builder: (context) {
                                  final paymentGatewaysList = CartCubit.get(context).paymentGatewaysList
                                      .where((e) =>
                                  (true == e.enabled) &&
                                      ('cod' != e.id))
                                      .toList()
                                      .toList();
                                  return ListView.separated(
                                    padding: EdgeInsets.fromLTRB(
                                      0,
                                      12.0,
                                      0,
                                      12.0,
                                    ),
                                    scrollDirection: Axis.vertical,
                                    itemCount:
                                    paymentGatewaysList.length,
                                    separatorBuilder: (_, __) =>
                                        SizedBox(height: 12.0),
                                    itemBuilder: (context,
                                        paymentGatewaysListIndex) {
                                      final paymentGatewaysListItem =
                                      paymentGatewaysList[
                                      paymentGatewaysListIndex];
                                      return Padding(
                                        padding: EdgeInsetsDirectional
                                            .fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        child: InkWell(
                                          onTap: () async {
                                            cubit.selectPaymentGateway(paymentGatewaysListItem.id);
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color: AppColors.primaryBackground,
                                              borderRadius:
                                              BorderRadius
                                                  .circular(12.0),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.all(
                                                  16.0),
                                              child: Row(
                                                mainAxisSize:
                                                MainAxisSize.max,
                                                children: [
                                                  PaymentImageWidget(id: paymentGatewaysListItem.id),
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                      EdgeInsetsDirectional
                                                          .fromSTEB(
                                                          16.0,
                                                          0.0,
                                                          0.0,
                                                          0.0),
                                                      child: Text(paymentGatewaysListItem.methodTitle,
                                                        textAlign:
                                                        TextAlign
                                                            .start,
                                                        style: AppTextStyles.bodyMedium()
                                                            .copyWith(
                                                          fontFamily:
                                                          'SF Pro Display',
                                                          fontSize:
                                                          16.0,
                                                          letterSpacing:
                                                          0.0,
                                                          fontWeight:
                                                          FontWeight.w600,
                                                          height:
                                                          1.5,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Builder(
                                                    builder:
                                                        (context) {
                                                      if (cubit.selectedPaymentGateway == paymentGatewaysListItem.id) {
                                                        return Container(
                                                          width: 24.0,
                                                          height: 24.0,
                                                          decoration:
                                                          BoxDecoration(
                                                            shape: BoxShape.circle,
                                                            border: Border.all(
                                                              color: AppColors.primary,
                                                              width: 1.0,
                                                            ),
                                                          ),
                                                          alignment: AlignmentDirectional(0.0, 0.0),
                                                          child:
                                                          Container(
                                                            width: 14.0,
                                                            height: 14.0,
                                                            decoration: BoxDecoration(
                                                              color: AppColors.primary,
                                                              shape: BoxShape.circle,
                                                            ),
                                                          ),
                                                        );
                                                      } else {
                                                        return Container(
                                                          width: 24.0,
                                                          height:
                                                          24.0,
                                                          decoration:
                                                          BoxDecoration(
                                                            shape: BoxShape.circle,
                                                            border: Border.all(
                                                              color: AppColors.black20,
                                                              width: 1.0,
                                                            ),
                                                          ),
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            Align(
                              alignment:
                              AlignmentDirectional(0.0, 1.0),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.primaryBackground,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment:
                                  CrossAxisAlignment.center,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("total".tr(),
                                              textAlign:
                                              TextAlign.start,
                                              style: AppTextStyles.bodyMedium()
                                                  .copyWith(
                                                fontFamily: 'SF Pro Display',
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.normal,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                              EdgeInsetsDirectional
                                                  .fromSTEB(
                                                  0.0,
                                                  2.0,
                                                  0.0,
                                                  0.0),
                                              child: Text(
                                                formatPrice(cubit.orderDetails!.total, context),
                                                textAlign: TextAlign.start,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                  fontFamily: 'SF Pro Display',
                                                  fontSize: 18.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Builder(
                                        builder: (context) {
                                          if (cubit.isBack) {
                                            return Padding(
                                              padding: EdgeInsets.all(
                                                  12.0),
                                              child: MainButton(
                                                width: 200.w,
                                                onPressed: () async {
                                                cubit.changeBack(false);
                                                context.pop();
                                                },
                                                text: "back".tr(),
                                              ),
                                            );
                                          } else {
                                            return Padding(
                                              padding: EdgeInsets.all(
                                                  12.0),
                                              child: MainButton(
                                                onPressed: ()  {
                                                  cubit.changeMainProcess(true);
                                                  if (cubit.selectedPaymentGateway == 'paymob-pixel') {
                                                    cubit.payWithPayMob(index: index);
                                                  }
                                                  if (cubit.selectedPaymentGateway == 'tamara-gateway') {
                                                    cubit.startTamaraPayment(context, index);
                                                  }
                                                  else {
                                                    AppToast.show(
                                                        message: "select_payment_method"
                                                            .tr(),
                                                        isError: true);
                                                    cubit.changeMainProcess(
                                                        false);
                                                  }
                                                },
                                                text: "pay_for_order".tr(),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (cubit.mainProcess)
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0x67DFEAE2),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: SizedBox(
                        width: 40.0,
                        height: 40.0,
                        child: CustomCircularProgressIndicator(size: 40,),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {
          final cubit = ProfileCubit.get(context);
        if(state is PayWithPayMobSuccessState){
          context.push("/paymob-web",
              extra: {
                "url" : state.iframeUrl,
                "isFromMyOrders" : true,
                "orderId" : cubit.orders[index].id.toString(),
                "index" : index
              }
          );
        }
          if(state is PayWithTamaraSuccessState){
            context.push("/tamara-web",
                extra: {
                  "url" : state.url,
                  "isFromMyOrders" : true,
                  "orderId" : cubit.orders[index].id.toString(),
                  "index" : index
                }
            );
          }
        if(state is UpdateOrderSuccessState){
          cubit.orderDetails!.status = "processing";
          context.pop();
        }
      },
    );
  }
}

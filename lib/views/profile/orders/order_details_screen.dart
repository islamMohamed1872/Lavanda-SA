import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/profile/widgets/cancel_order_dialog.dart';
import 'package:lavanda/widgets/app_divider.dart';
import 'package:lavanda/widgets/custom_circular_progress_indicator.dart';

import '../../../util/util.dart';

class OrderDetailsScreen extends StatelessWidget {
  final String orderId;
  final int index;
  const OrderDetailsScreen({super.key, required this.orderId, required this.index});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit,ProfileStates>(
      builder: (context,state) {
        final cubit = ProfileCubit.get(context);
        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          body: SafeArea(
            top: true,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.lightGray,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                 CustomAppBar(isBack: true,title: "order_details".tr(),),
                  ConditionalBuilder(
                      condition: state is !GetOrderDetailsLoadingState&&state is !UpdateOrderLoadingState&&cubit.orderDetails!=null,
                      builder: (context) => Expanded(
                        child: RefreshIndicator(
                          key: Key('RefreshIndicator_jpz7zvo3'),
                          color: AppColors.primary,
                          onRefresh: () async {
                            cubit.getOrderDetails(orderId: orderId);
                          },
                          child: ListView(
                            padding: EdgeInsets.fromLTRB(0, 12.0, 0, 0,),
                            scrollDirection: Axis.vertical,
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.secondaryBackground,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: RichText(
                                              textScaler: MediaQuery.of(context).textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: "order_id".tr(),
                                                    style: TextStyle(
                                                      fontFamily: 'SF Pro Display',
                                                      color: AppColors.primaryText,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 17.0,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: orderId,
                                                    style: TextStyle(
                                                      fontFamily: 'SF Pro Display',
                                                      color: AppColors.primaryText,
                                                      fontWeight: FontWeight.w500,
                                                      fontSize: 17.0,
                                                    ),
                                                  )
                                                ],
                                                style: AppTextStyles
                                                    .bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 17.0,
                                                  letterSpacing:
                                                  0.17,
                                                  fontWeight:
                                                  FontWeight
                                                      .w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),
                                          ),
                                          Container(
                                            decoration: BoxDecoration(
                                              color: () {
                                                if ('pending' == cubit.orderDetails!.status) {
                                                  return Color(
                                                      0xFFFFF5E0);
                                                } else if (
                                                'cancelled' ==
                                                    cubit.orderDetails!.status) {
                                                  return Color(
                                                      0xFFFFF3F3);
                                                } else if ('processing' ==
                                                    cubit.orderDetails!.status) {
                                                  return Color(
                                                      0xFFF9EDF9);
                                                } else if ('refunded' ==
                                                    cubit.orderDetails!.status) {
                                                  return Color(
                                                      0xFFF5F5F5);
                                                } else if ('on-hold' ==
                                                    cubit.orderDetails!.status) {
                                                  return Color(
                                                      0xFFE5EAFB);
                                                } else if ('failed' ==
                                                    cubit.orderDetails!.status) {
                                                  return Color(
                                                      0xFFFFF3F3);
                                                } else if ('checkout-draft' ==
                                                    cubit.orderDetails!.status) {
                                                  return Color(
                                                      0xFFE8F2F1);
                                                } else {
                                                  return Color(
                                                      0xFFEEFCF0);
                                                }
                                              }(),
                                              borderRadius:
                                              BorderRadius
                                                  .circular(37.0),
                                            ),
                                            child: Padding(
                                              padding:
                                              EdgeInsetsDirectional
                                                  .fromSTEB(
                                                  10.0,
                                                  5.0,
                                                  10.0,
                                                  5.0),
                                              child: Text(
                                                cubit.orderDetails!.status,
                                                textAlign:
                                                TextAlign.center,
                                                maxLines: 1,
                                                style: AppTextStyles
                                                    .bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  color: () {
                                                    if ('pending' == cubit.orderDetails!.status) {
                                                      return Color(
                                                          0xFFD99B0C);
                                                    } else if ('cancelled' == cubit.orderDetails!.status) {
                                                      return Color(
                                                          0xFFFC0A15);
                                                    } else if ('processing' == cubit.orderDetails!.status) {
                                                      return Color(
                                                          0xFFB963BE);
                                                    } else if ('refunded' == cubit.orderDetails!.status) {
                                                      return Color(
                                                          0xFF696969);
                                                    } else if ('on-hold' == cubit.orderDetails!.status) {
                                                      return Color(
                                                          0xFF384AA7);
                                                    } else if ('failed' == cubit.orderDetails!.status) {
                                                      return Color(
                                                          0xFFFC0A15);
                                                    } else if ('checkout-draft' == cubit.orderDetails!.status) {
                                                      return Color(
                                                          0xFF069484);
                                                    } else {
                                                      return Color(
                                                          0xFF04B155);
                                                    }
                                                  }(),
                                                  fontSize: 16.0,
                                                  letterSpacing:
                                                  0.0,
                                                  fontWeight:
                                                  FontWeight
                                                      .normal,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0, 4.0, 0.0, 0.0),
                                        child: Row(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          children: [
                                            Padding(
                                              padding:
                                              EdgeInsetsDirectional
                                                  .fromSTEB(
                                                  0.0,
                                                  0.0,
                                                  8.0,
                                                  0.0),
                                              child: Container(
                                                width: 10.0,
                                                height: 10.0,
                                                decoration:
                                                BoxDecoration(
                                                  color: AppColors.primary,
                                                  shape:
                                                  BoxShape.circle,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: RichText(
                                                textScaler:
                                                MediaQuery.of(
                                                    context)
                                                    .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "${"order_at".tr()} ",
                                                      style: AppTextStyles
                                                          .bodyMedium()
                                                          .copyWith(
                                                        fontFamily:
                                                        'SF Pro Display',
                                                        fontSize:
                                                        16.0,
                                                        letterSpacing:
                                                        0.0,
                                                        fontWeight:
                                                        FontWeight
                                                            .normal,
                                                        height:
                                                        1.5,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: formatOrderDateTime(cubit.orderDetails!.dateCreated),
                                                      style:
                                                      TextStyle(
                                                        fontFamily:
                                                        'SF Pro Display',
                                                        color: AppColors.primaryText,
                                                        fontWeight:
                                                        FontWeight
                                                            .normal,
                                                        fontSize:
                                                        16.0,
                                                        height: 1.5,
                                                      ),
                                                    )
                                                  ],
                                                  style: AppTextStyles
                                                      .bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize:
                                                    16.0,
                                                    letterSpacing:
                                                    0.0,
                                                    fontWeight:
                                                    FontWeight
                                                        .normal,
                                                    height:
                                                    1.5,
                                                  ),
                                                ),
                                                textAlign:
                                                TextAlign.start,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0, 5.0, 0.0, 0.0),
                                        child: RichText(
                                          textScaler:
                                          MediaQuery.of(context)
                                              .textScaler,
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text:  "${"payment_method".tr()} ",
                                                style: AppTextStyles
                                                    .bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 16.0,
                                                  letterSpacing:
                                                  0.0,
                                                  fontWeight:
                                                  FontWeight
                                                      .normal,
                                                  height: 1.5,
                                                ),
                                              ),
                                              TextSpan(
                                                text: cubit.orderDetails!.paymentMethodTitle,
                                                style: AppTextStyles
                                                    .bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 16.0,
                                                  letterSpacing:
                                                  0.0,
                                                  height: 1.5,
                                                ),
                                              )
                                            ],
                                            style: AppTextStyles
                                                .bodyMedium()
                                                .copyWith(
                                              fontFamily:
                                              'SF Pro Display',
                                              fontSize: 16.0,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                              FontWeight
                                                  .normal,
                                              height: 1.5,
                                            ),
                                          ),
                                          textAlign: TextAlign.start,
                                        ),
                                      ),
                                      if ('pending' == cubit.orderDetails!.status)
                                        Padding(
                                          padding:
                                          EdgeInsetsDirectional
                                              .fromSTEB(0.0, 9.0,
                                              0.0, 0.0),
                                          child: Row(
                                            mainAxisSize:
                                            MainAxisSize.max,
                                            mainAxisAlignment:
                                            MainAxisAlignment
                                                .spaceAround,
                                            children: [
                                              InkWell(
                                                splashColor: Colors
                                                    .transparent,
                                                focusColor: Colors
                                                    .transparent,
                                                hoverColor: Colors
                                                    .transparent,
                                                highlightColor: Colors
                                                    .transparent,
                                                onTap: () async {
                                                  await showModalBottomSheet(
                                                    isScrollControlled:
                                                    true,
                                                    backgroundColor:
                                                    Colors
                                                        .transparent,
                                                    enableDrag: false,
                                                    context: context,
                                                    builder:
                                                        (context) {
                                                      return GestureDetector(
                                                        onTap: () {
                                                          FocusScope.of(
                                                              context)
                                                              .unfocus();
                                                          FocusManager
                                                              .instance
                                                              .primaryFocus
                                                              ?.unfocus();
                                                        },
                                                        child:
                                                        Padding(
                                                          padding: MediaQuery
                                                              .viewInsetsOf(
                                                              context),
                                                          child: CancelOrderDialog(
                                                            onTapYes: () async {
                                                              cubit.cancelOrder(orderId: orderId, index: index);
                                                            },
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                                child: Text("cancel_order".tr(),
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    color: AppColors.error,
                                                    fontSize:
                                                    14.0,
                                                    letterSpacing:
                                                    0.0,
                                                    fontWeight:
                                                    FontWeight
                                                        .w500,
                                                    height:
                                                    1.5,
                                                  ),
                                                ),
                                              ),
                                              InkWell(
                                                splashColor: Colors
                                                    .transparent,
                                                focusColor: Colors
                                                    .transparent,
                                                hoverColor: Colors
                                                    .transparent,
                                                highlightColor: Colors
                                                    .transparent,
                                                onTap: () async {
                                                  context.push("/pay-for-order",
                                                  extra: {
                                                    "index" :index
                                                  }
                                                  );
                                                },
                                                child: Text("pay_for_order".tr(),
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    color: AppColors.success,
                                                    fontSize:
                                                    14.0,
                                                    letterSpacing:
                                                    0.0,
                                                    fontWeight:
                                                    FontWeight
                                                        .w500,
                                                    height:
                                                    1.5,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                              const AppDivider(),
                              Builder(
                                builder: (context) {
                                  final productList = cubit.orderDetails!.items;

                                  return Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: List.generate(
                                          productList.length,
                                              (productListIndex) {
                                            final productListItem =
                                            productList[
                                            productListIndex];
                                            return Container(
                                              width: double.infinity,
                                              decoration: BoxDecoration(
                                                color: AppColors.secondaryBackground,
                                              ),
                                              child: Padding(
                                                padding:
                                                EdgeInsetsDirectional
                                                    .fromSTEB(
                                                    12.0,
                                                    12.0,
                                                    12.0,
                                                    12.0),
                                                child: Column(
                                                    mainAxisSize: MainAxisSize.max,
                                                    crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                    spacing: 24,
                                                    children: [
                                                      Row(
                                                        mainAxisSize:
                                                        MainAxisSize.max,
                                                        crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                        children: [
                                                          if ('' != productListItem.image)
                                                            Padding(
                                                              padding:
                                                              EdgeInsetsDirectional
                                                                  .fromSTEB(
                                                                  0.0,
                                                                  0.0,
                                                                  16.0,
                                                                  0.0),
                                                              child:
                                                              Container(
                                                                width: 88.0,
                                                                height: 88.0,
                                                                decoration:
                                                                BoxDecoration(
                                                                  borderRadius:
                                                                  BorderRadius.circular(
                                                                      16.0),
                                                                  border:
                                                                  Border
                                                                      .all(
                                                                    color: AppColors.black20,
                                                                    width:
                                                                    1.0,
                                                                  ),
                                                                ),
                                                                child:
                                                                ClipRRect(
                                                                  borderRadius:
                                                                  BorderRadius.circular(
                                                                      16.0),
                                                                  child:
                                                                  CachedNetworkImage(
                                                                    fadeInDuration: Duration(milliseconds: 200),
                                                                    fadeOutDuration: Duration(milliseconds: 200),
                                                                    imageUrl: productListItem.image,
                                                                    width: double.infinity,
                                                                    height: double.infinity,
                                                                    fit: BoxFit.cover,
                                                                    errorWidget: (context, error, stackTrace) =>
                                                                        Image.asset('assets/images/error_image.png',
                                                                          width: double.infinity,
                                                                          height: double.infinity,
                                                                          fit: BoxFit.cover,
                                                                        ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          Expanded(
                                                            child: Column(
                                                              mainAxisSize: MainAxisSize.max,
                                                              mainAxisAlignment: MainAxisAlignment.start,
                                                              crossAxisAlignment: CrossAxisAlignment.start,
                                                              children: [
                                                                Text(
                                                                  removeHtmlEntities(productListItem.name),
                                                                  textAlign: TextAlign.start,
                                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                                    fontFamily: 'SF Pro Display',
                                                                    fontSize: 16.0,
                                                                    letterSpacing: 0.0,
                                                                    fontWeight:
                                                                    FontWeight.w600,
                                                                    height:
                                                                    1.5,
                                                                  ),
                                                                ),
                                                                Row(
                                                                    mainAxisSize: MainAxisSize.max,
                                                                    mainAxisAlignment: MainAxisAlignment.start,
                                                                    crossAxisAlignment: CrossAxisAlignment.end,
                                                                    spacing: 12,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                        Padding(
                                                                          padding: EdgeInsetsDirectional.fromSTEB(
                                                                              0.0,
                                                                              12.0,
                                                                              0.0,
                                                                              0.0),
                                                                          child:
                                                                          Column(
                                                                            mainAxisSize:
                                                                            MainAxisSize.max,
                                                                            mainAxisAlignment:
                                                                            MainAxisAlignment.end,
                                                                            crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                            children: [
                                                                              RichText(
                                                                                textScaler: MediaQuery.of(context).textScaler,
                                                                                text: TextSpan(
                                                                                  children: [
                                                                                    TextSpan(
                                                                                      text: "qty".tr(),
                                                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                                                        fontFamily: 'SF Pro Display',
                                                                                        color: AppColors.secondaryText,
                                                                                        fontSize: 15.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w500,
                                                                                      ),
                                                                                    ),
                                                                                    TextSpan(
                                                                                      text: productListItem.quantity.toString(),
                                                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                                                        fontFamily: 'SF Pro Display',
                                                                                        fontSize: 15.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w500,
                                                                                      ),
                                                                                    )
                                                                                  ],
                                                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                                                    fontFamily: 'SF Pro Display',
                                                                                    color: AppColors.primaryText,
                                                                                    fontSize: 15.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w500,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                              Padding(
                                                                                padding: EdgeInsetsDirectional.fromSTEB(0.0, 4.0, 0.0, 0.0),
                                                                                child: RichText(
                                                                                  textScaler: MediaQuery.of(context).textScaler,
                                                                                  text: TextSpan(
                                                                                    children: [
                                                                                      TextSpan(
                                                                                        text: "${"total".tr()} : ",
                                                                                        style: AppTextStyles.bodyMedium().copyWith(
                                                                                          fontFamily: 'SF Pro Display',
                                                                                          color: AppColors.secondaryText,
                                                                                          fontSize: 15.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                        ),
                                                                                      ),
                                                                                      TextSpan(
                                                                                        text: formatPrice(productListItem.subTotal, context),
                                                                                        style: AppTextStyles.bodyMedium().copyWith(
                                                                                          fontFamily: 'SF Pro Display',
                                                                                          fontSize: 15.0,
                                                                                          letterSpacing: 0.0,
                                                                                          fontWeight: FontWeight.w500,
                                                                                        ),
                                                                                      )
                                                                                    ],
                                                                                    style: AppTextStyles.bodyMedium().copyWith(
                                                                                      fontFamily: 'SF Pro Display',
                                                                                      color: AppColors.primaryText,
                                                                                      fontSize: 15.0,
                                                                                      letterSpacing: 0.0,
                                                                                      fontWeight: FontWeight.w500,
                                                                                    ),
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ]
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      if ('completed' == cubit.orderDetails!.status)
                                                        Align(alignment: AlignmentDirectional(1.0, 0.0),
                                                          child: InkWell(
                                                            onTap: () async {

                                                            },
                                                            child: Text( "rate_this_product".tr(),
                                                              textAlign:
                                                              TextAlign
                                                                  .end,
                                                              maxLines: 1,
                                                              style: AppTextStyles.bodyMedium()
                                                                  .copyWith(
                                                                fontFamily: 'SF Pro Display',
                                                                color: AppColors.warning,
                                                                fontSize: 14.0,
                                                                letterSpacing: 0.0,
                                                                fontWeight:
                                                                FontWeight.normal,
                                                                height: 1.5,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                    ]
                                                ),
                                              ),
                                            );
                                          })
                                  );
                                },
                              ),
                              const AppDivider(),
                              Column(
                                  mainAxisSize: MainAxisSize.max,
                                  spacing: 12,
                                  children: [
                                    Container(
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryBackground,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            Text("billing_address".tr(),
                                              textAlign:
                                              TextAlign.start,
                                              style: AppTextStyles.bodyMedium().copyWith(
                                                fontFamily: 'SF Pro Display',
                                                fontSize: 17.0,
                                                letterSpacing: 0.17,
                                                fontWeight: FontWeight.w500,
                                                height: 1.5,
                                              ),
                                            ),
                                            Text(
                                              '${cubit.orderDetails!.billing.address1}, ${'' != cubit.orderDetails!.billing.address2?
                                              cubit.orderDetails!.billing.address2 : ''}${'' != cubit.orderDetails!.billing.address2 ? ', ' : ''}'
                                                  '${cubit.orderDetails!.billing.city}, ${cubit.orderDetails!.billing.postCode},'
                                                  ' ${'' != cubit.orderDetails!.billing.state ? cubit.orderDetails!.billing.state : ''}'
                                                  '${'' != cubit.orderDetails!.billing.state ? ', ' : ''}'
                                                  '${cubit.orderDetails!.billing.country}',
                                              textAlign: TextAlign.start,
                                              style: AppTextStyles.bodyMedium()
                                                  .copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize: 16.0,
                                                letterSpacing:
                                                0.0,
                                                fontWeight:
                                                FontWeight
                                                    .normal,
                                                height: 1.5,
                                              ),
                                            ),
                                            Padding(
                                              padding:
                                              EdgeInsetsDirectional
                                                  .fromSTEB(
                                                  0.0,
                                                  8.0,
                                                  0.0,
                                                  0.0),
                                              child: Text(cubit.orderDetails!.billing.phone,
                                                textAlign:
                                                TextAlign.start,
                                                style: AppTextStyles.bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 16.0,
                                                  letterSpacing:
                                                  0.0,
                                                  fontWeight:
                                                  FontWeight
                                                      .normal,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ]
                              ),
                              Padding(
                                padding:
                                EdgeInsetsDirectional.fromSTEB(
                                    0.0, 12.0, 0.0, 0.0),
                                child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    spacing: 12,
                                    children: [
                                      Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryBackground,
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(12.0),
                                          child: Column(
                                            mainAxisSize:
                                            MainAxisSize.max,
                                            crossAxisAlignment:
                                            CrossAxisAlignment
                                                .start,
                                            children: [
                                              Text("shipping_address".tr(),
                                                textAlign: TextAlign.start,
                                                style: AppTextStyles.bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 17.0,
                                                  letterSpacing:
                                                  0.17,
                                                  fontWeight:
                                                  FontWeight
                                                      .w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                EdgeInsetsDirectional
                                                    .fromSTEB(
                                                    0.0,
                                                    8.0,
                                                    0.0,
                                                    0.0),
                                                child: Text(
                                                  '${cubit.orderDetails!.shipping.address1}, ${'' != cubit.orderDetails!.shipping.address2 ?
                                                  cubit.orderDetails!.shipping.address2 : ''}${'' != cubit.orderDetails!.shipping.address2 ?
                                                  ', ' : ''}${cubit.orderDetails!.shipping.city}, ${cubit.orderDetails!.shipping.postCode},'
                                                      ' ${'' != cubit.orderDetails!.shipping.state ? cubit.orderDetails!.shipping.state : ''}'
                                                      '${'' != cubit.orderDetails!.shipping.country ? ', ' : ''}${cubit.orderDetails!.shipping.country}',
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize: 16.0,
                                                    letterSpacing:
                                                    0.0,
                                                    fontWeight:
                                                    FontWeight
                                                        .normal,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Padding(
                                                padding:
                                                EdgeInsetsDirectional
                                                    .fromSTEB(
                                                    0.0,
                                                    8.0,
                                                    0.0,
                                                    0.0),
                                                child: Text( cubit.orderDetails!.shipping.phone,
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize: 16.0,
                                                    letterSpacing:
                                                    0.0,
                                                    fontWeight:
                                                    FontWeight
                                                        .normal,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ]
                                ),
                              ),
                              Padding(
                                padding:
                                EdgeInsetsDirectional.fromSTEB(
                                    0.0, 12.0, 0.0, 0.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryBackground,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(12.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text("payment_summary".tr(),
                                          textAlign: TextAlign.start,
                                          style: AppTextStyles.bodyMedium()
                                              .copyWith(
                                            fontFamily:
                                            'SF Pro Display',
                                            fontSize: 17.0,
                                            letterSpacing: 0.17,
                                            fontWeight:
                                            FontWeight.w500,
                                            height: 1.5,
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                          EdgeInsetsDirectional
                                              .fromSTEB(0.0, 13.0,
                                              0.0, 12.0),
                                          child: Row(
                                            mainAxisSize:
                                            MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Text("sub_total".tr(),
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize:
                                                    17.0,
                                                    letterSpacing:
                                                    0.17,
                                                    fontWeight:
                                                    FontWeight
                                                        .w500,
                                                    height:
                                                    1.5,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                formatPrice(calculateTotal(cubit.orderDetails!.items), context),
                                                textAlign:
                                                TextAlign.start,
                                                style: AppTextStyles.bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 17.0,
                                                  letterSpacing:
                                                  0.17,
                                                  fontWeight:
                                                  FontWeight
                                                      .w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Divider(
                                          height: 1.0,
                                          thickness: 1.0,
                                          color: AppColors.black20,
                                        ),
                                        if (cubit.orderDetails!.items.isNotEmpty)
                                          Padding(
                                            padding:
                                            EdgeInsetsDirectional
                                                .fromSTEB(
                                                0.0,
                                                12.0,
                                                0.0,
                                                0.0),
                                            child: Builder(
                                              builder: (context) {
                                                final couponLinesList = cubit.orderDetails!.coupons;

                                                return Column(
                                                    mainAxisSize:
                                                    MainAxisSize.max,
                                                    spacing: 12,
                                                    children: List.generate(
                                                        couponLinesList
                                                            .length,
                                                            (couponLinesListIndex) {
                                                          final couponLinesListItem =
                                                          couponLinesList[
                                                          couponLinesListIndex];
                                                          return Row(
                                                            mainAxisSize:
                                                            MainAxisSize
                                                                .max,
                                                            children: [
                                                              Expanded(
                                                                child:
                                                                RichText(
                                                                  textScaler:
                                                                  MediaQuery.of(context)
                                                                      .textScaler,
                                                                  text:
                                                                  TextSpan(
                                                                    children: [
                                                                      TextSpan(text:"${"discount".tr()} : ",
                                                                        style: AppTextStyles.bodyMedium().copyWith(
                                                                          fontFamily: 'SF Pro Display',
                                                                          fontSize: 17.0,
                                                                          letterSpacing: 0.17,
                                                                          fontWeight: FontWeight.w500,
                                                                          height: 1.5,
                                                                        ),
                                                                      ),
                                                                      TextSpan(
                                                                        text: couponLinesListItem.code,
                                                                        style: TextStyle(
                                                                          fontFamily: 'SF Pro Display',
                                                                          color: AppColors.primaryText,
                                                                          fontWeight: FontWeight.w500,
                                                                          fontSize: 17.0,
                                                                          height: 1.5,
                                                                        ),
                                                                      )
                                                                    ],
                                                                    style: AppTextStyles.bodyMedium().copyWith(
                                                                      fontFamily: 'SF Pro Display',
                                                                      fontSize: 17.0,
                                                                      letterSpacing: 0.17,
                                                                      fontWeight: FontWeight.w500,
                                                                      height: 1.5,
                                                                    ),
                                                                  ),
                                                                  textAlign: TextAlign.start,
                                                                ),
                                                              ),
                                                              Text(
                                                                '- ${formatPrice(couponLinesListItem.discount,context)}',
                                                                textAlign: TextAlign.start,
                                                                style: AppTextStyles.bodyMedium().copyWith(
                                                                  fontFamily:
                                                                  'SF Pro Display',
                                                                  color: AppColors.success,
                                                                  fontSize: 17.0,
                                                                  letterSpacing: 0.17,
                                                                  fontWeight:
                                                                  FontWeight.w500,
                                                                  height: 1.5,
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        })
                                                );
                                              },
                                            ),
                                          ),
                                        Padding(
                                          padding:
                                          EdgeInsetsDirectional
                                              .fromSTEB(0.0, 12.0,
                                              0.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Text("shipping".tr(),
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily: 'SF Pro Display',
                                                    fontSize: 17.0,
                                                    letterSpacing: 0.17,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                '+${formatPrice(cubit.orderDetails!.shippingTotal,context)}',
                                                textAlign:
                                                TextAlign.start,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                  fontFamily: 'SF Pro Display',
                                                  color: AppColors.primaryText,
                                                  fontSize: 17.0,
                                                  letterSpacing: 0.17,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                          EdgeInsetsDirectional
                                              .fromSTEB(0.0, 6.0,
                                              0.0, 12.0),
                                          child: Builder(
                                            builder: (context) {
                                              final shippingList = cubit.orderDetails!.shippingLines;

                                              return Column(
                                                  mainAxisSize: MainAxisSize.max,
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  spacing: 6,
                                                  children: List.generate(
                                                      shippingList.length,
                                                          (shippingListIndex) {
                                                        final shippingListItem =
                                                        shippingList[
                                                        shippingListIndex];
                                                        return RichText(
                                                          textScaler: MediaQuery.of(context).textScaler,
                                                          text: TextSpan(
                                                            children: [
                                                              TextSpan(
                                                                text: "${"via".tr()} ",
                                                                style: AppTextStyles.bodyMedium().copyWith(
                                                                  fontFamily: 'SF Pro Display',
                                                                  fontSize: 14.0,
                                                                  letterSpacing: 0.14,
                                                                  fontWeight: FontWeight.normal,
                                                                  height: 1.5,
                                                                ),
                                                              ),
                                                              TextSpan( text:shippingListItem.methodTitle,
                                                                style: TextStyle(
                                                                  color: AppColors.primaryText,
                                                                  fontSize: 14.0,
                                                                  height: 1.5,
                                                                ),
                                                              )
                                                            ],
                                                            style: AppTextStyles.bodyMedium().copyWith(
                                                              fontFamily: 'SF Pro Display',
                                                              fontSize: 14.0,
                                                              letterSpacing: 0.14,
                                                              fontWeight: FontWeight.normal,
                                                              height: 1.5,
                                                            ),
                                                          ),
                                                          textAlign: TextAlign.start,
                                                        );
                                                      })
                                              );
                                            },
                                          ),
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Text("tax".tr(),
                                                  textAlign: TextAlign.start,
                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily: 'SF Pro Display',
                                                    fontSize: 17.0,
                                                    letterSpacing: 0.17,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Text('+${formatPrice(cubit.orderDetails!.totalTax, context)}',
                                                textAlign:
                                                TextAlign.start,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                  fontFamily: 'SF Pro Display',
                                                  color: AppColors.primaryText,
                                                  fontSize: 17.0,
                                                  letterSpacing: 0.17,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Padding(padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 12.0),
                                          child: Row(
                                            mainAxisSize:
                                            MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Text("refund".tr(),
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily: 'SF Pro Display',
                                                    fontSize: 17.0,
                                                    letterSpacing: 0.17,
                                                    fontWeight: FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                '-${formatPrice(cubit.orderDetails!.total, context)}',
                                                textAlign:
                                                TextAlign.start,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                  fontFamily: 'SF Pro Display',
                                                  color: AppColors.primaryText,
                                                  fontSize: 17.0,
                                                  letterSpacing: 0.17,
                                                  fontWeight: FontWeight.w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Divider(
                                          height: 1.0,
                                          thickness: 1.0,
                                          color: AppColors.black20,
                                        ),
                                        Padding(
                                          padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                                          child: Row(
                                            mainAxisSize:
                                            MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Text("total_payment_amount".tr(),
                                                  textAlign:
                                                  TextAlign.start,
                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily: 'SF Pro Display',
                                                    fontSize: 17.0,
                                                    letterSpacing: 0.17,
                                                    fontWeight: FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Builder(
                                                builder: (context) {
                                                  if ('refunded' != cubit.orderDetails!.status) {
                                                    return Text(
                                                      formatPrice(cubit.orderDetails!.total, context),
                                                      textAlign: TextAlign.start,
                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                        fontFamily: 'SF Pro Display',
                                                        color: AppColors.primaryText,
                                                        fontSize: 17.0,
                                                        letterSpacing: 0.17,
                                                        fontWeight: FontWeight.w500,
                                                        height: 1.5,
                                                      ),
                                                    );
                                                  } else {
                                                    return Text(
                                                      formatPrice(cubit.orderDetails!.total,context),
                                                      textAlign: TextAlign.start,
                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                        fontFamily: 'SF Pro Display',
                                                        color: AppColors.primaryText,
                                                        fontSize: 17.0,
                                                        letterSpacing: 0.17,
                                                        fontWeight: FontWeight.w500,
                                                        decoration: TextDecoration.lineThrough,
                                                        height: 1.5,
                                                      ),
                                                    );
                                                  }
                                                },
                                              ),
                                              if ('refunded' == cubit.orderDetails!.status)
                                                Padding(padding: EdgeInsetsDirectional.fromSTEB(4.0, 0.0, 0.0, 0.0),
                                                  child: Text(
                                                    formatPrice('0',context),
                                                    textAlign: TextAlign.start,
                                                    style: AppTextStyles.bodyMedium().copyWith(
                                                      fontFamily: 'SF Pro Display',
                                                      color: AppColors.primaryText,
                                                      fontSize: 17.0,
                                                      letterSpacing: 0.17,
                                                      fontWeight: FontWeight.w500,
                                                      height: 1.5,
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      fallback: (context) => Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CustomCircularProgressIndicator(
                              size: 50,
                              strokeWidth: 4,
                            ),
                          ],
                        ),
                      ),
                  ),
                ],
              ),
            ),
          ),
        );
      }
    );
  }
}

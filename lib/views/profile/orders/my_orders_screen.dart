import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/cart/widgets/no_orders_component.dart';

import '../../../models/order_model.dart';
import '../../../util/util.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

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
                  CustomAppBar(isBack: true,title: "my_orders".tr(),onTap: () {
                    context.push("/screens-holder");
                  },),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(),
                      child: RefreshIndicator(
                        key: Key('RefreshIndicator_zqxxu441'),
                        color: AppColors.primary,
                        onRefresh: () async {
                          cubit.ordersPagingController.refresh();
                        },
                        child: PagedListView.separated(
                          pagingController: cubit.ordersPagingController,
                          padding: EdgeInsets.fromLTRB(
                            0,
                            12.0,
                            0,
                            12.0,
                          ),
                          reverse: false,
                          scrollDirection: Axis.vertical,
                          separatorBuilder: (_, __) => SizedBox(height: 12.0),
                          builderDelegate: PagedChildBuilderDelegate<OrderModel>(
                            // Customize what your widget looks like when it's loading the first page.
                            firstPageProgressIndicatorBuilder: (_) => Center(
                                  child: SizedBox(
                                    width: 40.0,
                                    height: 40.0,
                                    child: CircularProgressIndicator(
                                      valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                        AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ),
                            // Customize what your widget looks like when it's loading another page.
                            newPageProgressIndicatorBuilder: (_) => Center(
                                  child: SizedBox(
                                    width: 40.0,
                                    height: 40.0,
                                    child: CircularProgressIndicator(
                                      valueColor:
                                      AlwaysStoppedAnimation<Color>(
                                        AppColors.primary,
                                      ),
                                    ),
                                  ),
                                ),
                            noItemsFoundIndicatorBuilder: (_) => Center(
                                  child: SizedBox(
                                    width: double.infinity,
                                    height: double.infinity,
                                    child: NoOrdersComponent(),
                                  ),
                                ),
                            itemBuilder: (context, _, orderListIndex) {
                              final orderListItem = cubit.orders[orderListIndex];
                              return InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  final orderId = orderListItem.id.toString();
                                  cubit.getOrderDetails(orderId: orderId);
                                  context.push("/order-details",
                                  extra: {
                                    "orderId" : orderId,
                                    "index" : orderListIndex
                                  }
                                  );
                                },
                                child: Container(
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
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: RichText(
                                                textScaler:
                                                MediaQuery.of(
                                                    context)
                                                    .textScaler,
                                                text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                      text: "order_id".tr(),
                                                      style:
                                                      TextStyle(
                                                        fontFamily:
                                                        'SF Pro Display',
                                                        color: AppColors.primaryText,
                                                        fontWeight:
                                                        FontWeight
                                                            .w500,
                                                        fontSize:
                                                        17.0,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: orderListItem.id.toString(),
                                                      style:
                                                      TextStyle(
                                                        fontFamily:
                                                        'SF Pro Display',
                                                        color: AppColors.primaryText,
                                                        fontWeight:
                                                        FontWeight
                                                            .w500,
                                                        fontSize:
                                                        17.0,
                                                      ),
                                                    )
                                                  ],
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
                                            ),
                                            Container(
                                              decoration:
                                              BoxDecoration(
                                                color: () {
                                                  if ('pending' == orderListItem.status) {
                                                    return Color(
                                                        0xFFFFF5E0);
                                                  } else if ('cancelled' == orderListItem.status) {
                                                    return Color(
                                                        0xFFFFF3F3);
                                                  } else if ('processing' == orderListItem.status) {
                                                    return Color(
                                                        0xFFF9EDF9);
                                                  } else if ('refunded' == orderListItem.status) {
                                                    return Color(
                                                        0xFFF5F5F5);
                                                  } else if ('on-hold' == orderListItem.status) {
                                                    return Color(
                                                        0xFFE5EAFB);
                                                  } else if ('failed' == orderListItem.status) {
                                                    return Color(
                                                        0xFFFFF3F3);
                                                  } else if ('checkout-draft' == orderListItem.status) {
                                                    return Color(
                                                        0xFFE8F2F1);
                                                  } else {
                                                    return Color(
                                                        0xFFEEFCF0);
                                                  }
                                                }(),
                                                borderRadius:
                                                BorderRadius
                                                    .circular(
                                                    37.0),
                                              ),
                                              child: Padding(
                                                padding:
                                                EdgeInsetsDirectional
                                                    .fromSTEB(
                                                    10.0,
                                                    5.0,
                                                    10.0,
                                                    5.0),
                                                child: Text( orderListItem.status,
                                                  textAlign: TextAlign
                                                      .center,
                                                  maxLines: 1,
                                                  style: AppTextStyles
                                                      .bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    color: () {
                                                      if ('pending' ==
                                                          orderListItem.status) {
                                                        return Color(
                                                            0xFFD99B0C);
                                                      } else if ('cancelled' == orderListItem.status) {
                                                        return Color(
                                                            0xFFFC0A15);
                                                      } else if ('processing' == orderListItem.status) {
                                                        return Color(
                                                            0xFFB963BE);
                                                      } else if ('refunded' == orderListItem.status) {
                                                        return Color(
                                                            0xFF696969);
                                                      } else if ('on-hold' == orderListItem.status) {
                                                        return Color(
                                                            0xFF384AA7);
                                                      } else if ('failed' == orderListItem.status) {
                                                        return Color(
                                                            0xFFFC0A15);
                                                      } else if ('checkout-draft' == orderListItem.status) {
                                                        return Color(
                                                            0xFF069484);
                                                      } else {
                                                        return Color(
                                                            0xFF04B155);
                                                      }
                                                    }(),
                                                    fontSize:
                                                    16.0,
                                                    letterSpacing:
                                                    0.0,
                                                    fontWeight:
                                                    FontWeight
                                                        .normal,
                                                    height:
                                                    1.2,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding:
                                          EdgeInsetsDirectional
                                              .fromSTEB(0.0, 4.0,
                                              0.0, 0.0),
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
                                                    shape: BoxShape
                                                        .circle,
                                                  ),
                                                ),
                                              ),
                                              RichText(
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
                                                        height:
                                                        1.5,
                                                      ),
                                                    ),
                                                    TextSpan(
                                                      text: formatOrderDateTime(
                                                          orderListItem.dateCreated),
                                                      style: AppTextStyles
                                                          .bodyMedium()
                                                          .copyWith(
                                                        fontFamily:
                                                        'SF Pro Display',
                                                        fontSize:
                                                        16.0,
                                                        letterSpacing:
                                                        0.0,
                                                        height:
                                                        1.5,
                                                      ),
                                                    )
                                                  ],
                                                  style: AppTextStyles
                                                      .bodyMedium()
                                                      .copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    letterSpacing:
                                                    0.0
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
                              );
                            },
                          ),
                        ),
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

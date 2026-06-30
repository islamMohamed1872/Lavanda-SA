import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/cart/cart_states.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/util/util.dart';
import 'package:lavanda/views/cart/paymob_webview.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/cart/widgets/no_payment_gatway_widget.dart';
import 'package:lavanda/views/cart/widgets/payment_image_widget.dart';
import 'package:lavanda/views/cart/widgets/radio_indicator.dart';
import 'package:lavanda/widgets/app_divider.dart';
import 'package:lavanda/widgets/main_button.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:styled_divider/styled_divider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/app_colors.dart';
import '../../models/payment_gateway_model.dart';
import '../../widgets/custom_circular_progress_indicator.dart';

class CheckoutScreen extends StatelessWidget {

  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(title: "checkout".tr(),isBack: true,),
            Expanded(
              child: BlocConsumer<CartCubit, CartStates>(
                builder: (context, state) {
                  final cubit = CartCubit.get(context);
                  print(state);
                  return Container(
                    decoration: BoxDecoration(),
                    child: Stack(
                      children: [
                        RefreshIndicator(
                          key: Key('RefreshIndicator_ww16bb63'),
                          color: AppColors.primary,
                          onRefresh: () async {
                            cubit.cart.clear();
                            cubit.cartModel = null;
                            cubit.getCart();
                          },
                          child: ListView(
                            padding: EdgeInsets.fromLTRB(0, 12.0, 0, 92.0),
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            children: [
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryBackground,
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                    90.0,
                                    10.0,
                                    90.0,
                                    14.0,
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Container(
                                            width: 40.0,
                                            height: 40.0,
                                            decoration: BoxDecoration(
                                              color: AppColors.secondary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                0.0,
                                                0.0,
                                              ),
                                              child: Icon(
                                                Icons.shopping_cart,
                                                color: AppColors.primary,
                                                size: 20.0,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0.0,
                                                  5.0,
                                                  0.0,
                                                  0.0,
                                                ),
                                            child: Text(
                                              "my_cart".tr(),
                                              textAlign: TextAlign.start,
                                              style: AppTextStyles.bodyMedium()
                                                  .copyWith(
                                                    fontFamily:
                                                        'SF Pro Display',
                                                    fontSize: 14.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0.0,
                                                19.0,
                                                0.0,
                                                0.0,
                                              ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              StyledDivider(
                                                height: 1.0,
                                                thickness: 0.0,
                                                color: AppColors.primary,
                                                lineStyle:
                                                    DividerLineStyle.dashed,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Container(
                                            width: 40.0,
                                            height: 40.0,
                                            decoration: BoxDecoration(
                                              color: AppColors.secondary,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Align(
                                              alignment: AlignmentDirectional(
                                                0.0,
                                                0.0,
                                              ),
                                              child: Icon(
                                                Icons.payments_rounded,
                                                color: AppColors.primary,
                                                size: 20.0,
                                              ),
                                            ),
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0.0,
                                                  5.0,
                                                  0.0,
                                                  0.0,
                                                ),
                                            child: Text(
                                              "payment".tr(),
                                              textAlign: TextAlign.start,
                                              style: AppTextStyles.bodyMedium()
                                                  .copyWith(
                                                    fontFamily:
                                                        'SF Pro Display',
                                                    color:
                                                        AppColors.primaryText,
                                                    fontSize: 14.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              Builder(
                                builder: (context) {
                                  if(cubit.cartModel==null) return SizedBox.shrink();
                                  if (('' ==
                                          cubit
                                              .cartModel!
                                              .billingAddress
                                              .firstName) ||
                                      ('' ==
                                          cubit
                                              .cartModel!
                                              .billingAddress
                                              .lastName) ||
                                      ('' ==
                                          cubit
                                              .cartModel!
                                              .billingAddress
                                              .address1) ||
                                      ('' ==
                                          cubit
                                              .cartModel!
                                              .billingAddress
                                              .city) ||
                                      ('' ==
                                          cubit
                                              .cartModel!
                                              .billingAddress
                                              .postCode) ||
                                      ('' ==
                                          cubit
                                              .cartModel!
                                              .billingAddress
                                              .country) ||
                                      ('' ==
                                          cubit
                                              .cartModel!
                                              .billingAddress
                                              .phone)) {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0,
                                        12.0,
                                        0.0,
                                        0.0,
                                      ),
                                      child: InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          if(cubit.cartModel!=null){
                                            context.push("/address",
                                                extra: {
                                                  'isEditing': false,
                                                  'isShipping': false,
                                                  'address': cubit.cartModel!.billingAddress
                                                }
                                            );
                                          }
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color:
                                                AppColors.secondaryBackground,
                                          ),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0.0,
                                                  32.0,
                                                  0.0,
                                                  32.0,
                                                ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.max,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0.0,
                                                        0.0,
                                                        12.0,
                                                        0.0,
                                                      ),
                                                  child: SvgPicture.asset(
                                                    'assets/images/add-square.svg',
                                                    width: 24.0,
                                                    height: 24.0,
                                                    fit: BoxFit.cover,
                                                  ),
                                                ),
                                                Text(
                                                  "add_address".tr(),
                                                  textAlign: TextAlign.start,
                                                  style:
                                                      AppTextStyles.bodyMedium()
                                                          .copyWith(
                                                            fontFamily:
                                                                'SF Pro Display',
                                                            fontSize: 18.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            height: 1.5,
                                                          ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0,
                                        12.0,
                                        0.0,
                                        0.0,
                                      ),
                                      child: Container(
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: AppColors.secondaryBackground,
                                        ),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                12.0,
                                                6.0,
                                                6.0,
                                                12.0,
                                              ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsetsDirectional.fromSTEB(
                                                            0.0,
                                                            6.0,
                                                            0.0,
                                                            0.0,
                                                          ),
                                                      child: Text(
                                                        "billing_address".tr(),
                                                        textAlign:
                                                            TextAlign.start,
                                                        style: AppTextStyles.bodyMedium()
                                                            .copyWith(
                                                              fontFamily:
                                                                  'SF Pro Display',
                                                              fontSize: 18.0,
                                                              letterSpacing:
                                                                  0.0,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              height: 1.5,
                                                            ),
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0.0,
                                                          6.0,
                                                          0.0,
                                                          0.0,
                                                        ),
                                                    child: Text(
                                                      "default_text".tr(),
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: AppTextStyles.bodyMedium()
                                                          .copyWith(
                                                            fontFamily:
                                                                'SF Pro Display',
                                                            color: AppColors
                                                                .success,
                                                            fontSize: 16.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight
                                                                    .normal,
                                                            height: 1.5,
                                                          ),
                                                    ),
                                                  ),
                                                  Container(
                                                    width: 6.0,
                                                    decoration: BoxDecoration(),
                                                  ),
                                                  InkWell(
                                                    onTap: () async {
                                                      cubit.initAddressScreenFields(address: cubit.cartModel!.billingAddress);
                                                      // print(cubit.cartModel!.billingAddress.country);
                                                      context.push("/address",
                                                          extra: {
                                                            'isEditing': true,
                                                            'isShipping': false,
                                                            'address': cubit.cartModel!.billingAddress
                                                          }
                                                      );
                                                    },
                                                    child: Container(
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Padding(
                                                        padding: EdgeInsets.all(
                                                          6.0,
                                                        ),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                0.0,
                                                              ),
                                                          child: SvgPicture.asset(
                                                            'assets/images/edit.svg',
                                                            width: 20.0,
                                                            height: 20.0,
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              Padding(
                                                padding:
                                                    EdgeInsetsDirectional.fromSTEB(
                                                      0.0,
                                                      4.0,
                                                      0.0,
                                                      4.0,
                                                    ),
                                                child: Text(
                                                  '${cubit.cartModel!.billingAddress.address1},'
                                                      ' ${'' != cubit.cartModel!.billingAddress.address2 ?
                                                  cubit.cartModel!.billingAddress.address2 : ''}${'' != cubit.cartModel!.billingAddress.address2 ? ', ' : ''}'
                                                      '${cubit.cartModel!.billingAddress.city}, ${cubit.cartModel!.billingAddress.postCode}, ${cubit.cartModel!.billingAddress.country}, ${cubit.cartModel!.billingAddress.state}',
                                                  textAlign: TextAlign.start,
                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight:
                                                    FontWeight.normal,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Text(cubit.cartModel!.billingAddress.phone,
                                                textAlign: TextAlign.start,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                  FontWeight.w600,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                              if (cubit.cartModel!=null&&!(('' == cubit.cartModel!.billingAddress.firstName) ||
                                  ('' ==cubit.cartModel!.billingAddress.lastName) ||
                                  ('' == cubit.cartModel!.billingAddress.address1) ||
                                  ('' ==cubit.cartModel!.billingAddress.city) ||
                                  ('' ==cubit.cartModel!.billingAddress.postCode) ||
                                  ('' ==cubit.cartModel!.billingAddress.country) ||
                                  ('' ==cubit.cartModel!.billingAddress.phone)))
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0,
                                    12.0,
                                    0.0,
                                    0.0,
                                  ),
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      color: AppColors.secondaryBackground,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                        12.0,
                                        6.0,
                                        6.0,
                                        12.0,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0.0,
                                                        6.0,
                                                        0.0,
                                                        0.0,
                                                      ),
                                                  child: Text("shipping_address".tr(),
                                                    textAlign: TextAlign.start,
                                                    style: AppTextStyles.bodyMedium().copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      fontSize: 18.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FontWeight.w600,
                                                      height: 1.5,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              if (!(('' == cubit.cartModel!.billingAddress.firstName) ||
                                                  ('' ==cubit.cartModel!.billingAddress.lastName) ||
                                                  ('' ==cubit.cartModel!.billingAddress.address1) ||
                                                  ('' ==cubit.cartModel!.billingAddress.city) ||
                                                  ('' ==cubit.cartModel!.billingAddress.postCode) ||
                                                  ('' ==cubit.cartModel!.billingAddress.country) ||
                                                  ('' ==cubit.cartModel!.billingAddress.phone)))
                                                InkWell(
                                                  onTap: () async {
                                                    if (cubit.differentShipping) {
                                                      cubit.initAddressScreenFields(address: cubit.cartModel!.shippingAddress);
                                                      context.push("/address",
                                                          extra: {
                                                            'isEditing': false,
                                                            'isShipping': true,
                                                            'address': cubit.cartModel!.shippingAddress
                                                          }
                                                      );
                                                    } else {
                                                      AppToast.show(message:"different_address".tr(),isError: true);
                                                    }
                                                  },
                                                  child: Container(
                                                    decoration: BoxDecoration(),
                                                    child: Padding(
                                                      padding: EdgeInsets.all(
                                                        6.0,
                                                      ),
                                                      child: ClipRRect(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              0.0,
                                                            ),
                                                        child: SvgPicture.asset(
                                                          'assets/images/edit.svg',
                                                          width: 20.0,
                                                          height: 20.0,
                                                          fit: BoxFit.cover,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  0.0,
                                                  4.0,
                                                  0.0,
                                                  0.0,
                                                ),
                                            child: InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                cubit.changeDifferentShipping();
                                                if ((('' ==cubit.cartModel!.billingAddress.firstName) ||
                                                    ('' ==cubit.cartModel!.billingAddress.lastName) ||
                                                    ('' ==cubit.cartModel!.billingAddress.address1) ||
                                                    ('' ==cubit.cartModel!.billingAddress.city) ||
                                                    ('' ==cubit.cartModel!.billingAddress.postCode) ||
                                                    ('' ==cubit.cartModel!.billingAddress.country) ||
                                                    ('' ==cubit.cartModel!.billingAddress.phone))&&cubit.differentShipping) {
                                                  cubit.initAddressScreenFields(address: cubit.cartModel!.shippingAddress);
                                                  context.push("/address",
                                                      extra: {
                                                        'isEditing': false,
                                                        'isShipping': true,
                                                        'address': cubit.cartModel!.shippingAddress
                                                      }
                                                  );
                                                }
                                                else{
                                                  if(!cubit.differentShipping) {
                                                    cubit.editShippingAddress();
                                                  }
                                                }
                                              },
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0.0,
                                                          0.0,
                                                          8.0,
                                                          0.0,
                                                        ),
                                                    child: Builder(
                                                      builder: (context) {
                                                        if (cubit.differentShipping) {
                                                          return Container(
                                                            width: 20.0,
                                                            height: 20.0,
                                                            decoration: BoxDecoration(
                                                              color: AppColors.primary,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    6.0,
                                                                  ),
                                                            ),
                                                            alignment:
                                                                AlignmentDirectional(
                                                                  0.0,
                                                                  0.0,
                                                                ),
                                                            child: Icon(
                                                              Icons
                                                                  .done_rounded,
                                                              color:
                                                                  Colors.white,
                                                              size: 14.0,
                                                            ),
                                                          );
                                                        } else {
                                                          return Container(
                                                            width: 20.0,
                                                            height: 20.0,
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    6.0,
                                                                  ),
                                                              border: Border.all(
                                                                color: AppColors.black20,
                                                              ),
                                                            ),
                                                          );
                                                        }
                                                      },
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Text(
                                                      ('' == cubit.cartModel!.billingAddress.firstName) ||
                                                              ('' == cubit.cartModel!.billingAddress.lastName) ||
                                                              ('' == cubit.cartModel!.billingAddress.address1) ||
                                                              ('' == cubit.cartModel!.billingAddress.city) ||
                                                              ('' == cubit.cartModel!.billingAddress.postCode) ||
                                                              ('' == cubit.cartModel!.billingAddress.country) ||
                                                              ('' == cubit.cartModel!.billingAddress.phone)
                                                          ? "add_new_address".tr()
                                                          : "ship_to_diff_address".tr(),
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                          fontFamily:
                                                          'SF Pro Display',
                                                          fontSize: 16.0,
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                          FontWeight
                                                              .normal,
                                                          height: 1.5
                                                      ),
                                                    ),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0.0,
                                                          0.0,
                                                          6.0,
                                                          0.0,
                                                        ),
                                                    child: SvgPicture.asset(
                                                      'assets/images/arrow-right.svg',
                                                      width: 16.0,
                                                      height: 16.0,
                                                      fit: BoxFit.cover,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          if (cubit.differentShipping &&
                                              !(('' == cubit.cartModel!.billingAddress.firstName) ||
                                                  ('' == cubit.cartModel!.billingAddress.lastName) ||
                                                  ('' == cubit.cartModel!.billingAddress.address1) ||
                                                  ('' == cubit.cartModel!.billingAddress.city) ||
                                                  ('' == cubit.cartModel!.billingAddress.postCode) ||
                                                  ('' == cubit.cartModel!.billingAddress.country) ||
                                                  ('' == cubit.cartModel!.billingAddress.phone)))
                                            Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    0.0,
                                                    4.0,
                                                    0.0,
                                                    4.0,
                                                  ),
                                              child: Text(
                                                '${cubit.cartModel!.billingAddress.address1},'
                                                    ' ${'' != cubit.cartModel!.billingAddress.address2 ?
                                                cubit.cartModel!.billingAddress.address2 : ''}${'' != cubit.cartModel!.billingAddress.address2 ? ', ' : ''}'
                                                    '${cubit.cartModel!.billingAddress.city}, ${cubit.cartModel!.billingAddress.postCode}, ${cubit.cartModel!.billingAddress.country}, ${cubit.cartModel!.billingAddress.state}',
                                                textAlign: TextAlign.start,
                                                style:
                                                    AppTextStyles.bodyMedium().copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      fontSize: 16.0,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                      FontWeight.normal,
                                                      height: 1.5,
                                                    ),
                                              ),
                                            ),
                                          if (cubit.differentShipping &&
                                              !((('' == cubit.cartModel!.billingAddress.firstName) ||
                                                ('' == cubit.cartModel!.billingAddress.lastName) ||
                                                ('' == cubit.cartModel!.billingAddress.address1) ||
                                                ('' == cubit.cartModel!.billingAddress.city) ||
                                                ('' == cubit.cartModel!.billingAddress.postCode) ||
                                                ('' == cubit.cartModel!.billingAddress.country) ||
                                                ('' == cubit.cartModel!.billingAddress.phone))))
                                            Text(cubit.cartModel!.billingAddress.phone,
                                              textAlign: TextAlign.start,
                                              style:
                                                  AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    height: 1.5,
                                                  ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              Builder(
                                builder: (context) {
                                  final cartList = cubit.cart;

                                  return Column(
                                    mainAxisSize: MainAxisSize.max,
                                    spacing: 12,
                                    children: List.generate(cartList.length, (
                                      cartListIndex,
                                    ) {
                                      final cartListItem =
                                          cartList[cartListIndex];
                                      return Column(
                                        children: [
                                          Container(
                                            width: double.infinity,
                                            decoration: BoxDecoration(
                                              color: AppColors.primaryBackground,
                                            ),
                                            child: Padding(
                                              padding:
                                                  EdgeInsetsDirectional.fromSTEB(
                                                    12.0,
                                                    10.0,
                                                    6.0,
                                                    12.0,
                                                  ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.max,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Padding(
                                                    padding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          0.0,
                                                          0.0,
                                                          16.0,
                                                          0.0,
                                                        ),
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              16.0,
                                                            ),
                                                        border: Border.all(
                                                          color: AppColors.black20,
                                                          width: 1.0,
                                                        ),
                                                      ),
                                                      child: Visibility(
                                                        visible: ('' != cartListItem.image),
                                                        child: ClipRRect(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                16.0,
                                                              ),
                                                          child: CachedNetworkImage(
                                                            fadeInDuration:
                                                                Duration(
                                                                  milliseconds: 200,
                                                                ),
                                                            fadeOutDuration:
                                                                Duration(
                                                                  milliseconds: 200,
                                                                ),
                                                            imageUrl: cartListItem.image,
                                                            width: 95.0,
                                                            height: 95.0,
                                                            fit: BoxFit.cover,
                                                            alignment: Alignment(
                                                              0.0,
                                                              0.0,
                                                            ),
                                                            errorWidget:
                                                                (
                                                                  context,
                                                                  error,
                                                                  stackTrace,
                                                                ) => Image.asset(
                                                                  'assets/images/error_image.png',
                                                                  width: 95.0,
                                                                  height: 95.0,
                                                                  fit: BoxFit.cover,
                                                                  alignment:
                                                                      Alignment(
                                                                        0.0,
                                                                        0.0,
                                                                      ),
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment.start,
                                                      children: [
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            Expanded(
                                                              child: Text(removeHtmlEntities(cartListItem.name),
                                                                textAlign:
                                                                    TextAlign.start,
                                                                style: AppTextStyles.bodyMedium().copyWith(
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
                                                          ],
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional.fromSTEB(
                                                                0.0,
                                                                4.0,
                                                                0.0,
                                                                0.0,
                                                              ),
                                                          child: Text(formatPrice(divideBy100(cartListItem.price), context),
                                                            textAlign:
                                                                TextAlign.start,
                                                            style:
                                                               AppTextStyles.bodyMedium().copyWith(
                                                                 fontFamily:
                                                                 'SF Pro Display',
                                                                 fontSize: 16.0,
                                                                 letterSpacing:
                                                                 0.16,
                                                                 fontWeight:
                                                                 FontWeight
                                                                     .w600,
                                                                 height: 1.5,
                                                               ),
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional.fromSTEB(
                                                                0.0,
                                                                4.0,
                                                                0.0,
                                                                0.0,
                                                              ),
                                                          child: RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                  context,
                                                                ).textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: "quantity".tr(),
                                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                                    fontFamily:
                                                                    'SF Pro Display',
                                                                    fontSize:
                                                                    16.0,
                                                                    letterSpacing:
                                                                    0.0,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                    height:
                                                                    1.5,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text: cartListItem.quantity.toString(),
                                                                  style: TextStyle(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    color: AppColors.primaryText,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 16.0,
                                                                    height: 1.5,
                                                                  ),
                                                                ),
                                                              ],
                                                              style: AppTextStyles.bodyMedium().copyWith(
                                                                fontFamily:
                                                                'SF Pro Display',
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight:
                                                                FontWeight
                                                                    .w600,
                                                                height: 1.5,
                                                              ),
                                                            ),
                                                            textAlign:
                                                                TextAlign.start,
                                                          ),
                                                        ),
                                                        Padding(
                                                          padding:
                                                              EdgeInsetsDirectional.fromSTEB(
                                                                0.0,
                                                                4.0,
                                                                0.0,
                                                                0.0,
                                                              ),
                                                          child: RichText(
                                                            textScaler:
                                                                MediaQuery.of(
                                                                  context,
                                                                ).textScaler,
                                                            text: TextSpan(
                                                              children: [
                                                                TextSpan(
                                                                  text: "total".tr(),
                                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                                    fontFamily:
                                                                    'SF Pro Display',
                                                                    fontSize:
                                                                    16.0,
                                                                    letterSpacing:
                                                                    0.0,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                    height:
                                                                    1.5,
                                                                  ),
                                                                ),
                                                                TextSpan(
                                                                  text:  formatPrice(
                                                                    divideBy100(
                                                                      cartListItem.totals.lineTotal
                                                                    ),
                                                                    context
                                                                  ),
                                                                  style: TextStyle(
                                                                    fontFamily:
                                                                        'SF Pro Display',
                                                                    color: AppColors.primaryText,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    fontSize: 16.0,
                                                                    height: 1.5,
                                                                  ),
                                                                ),
                                                              ],
                                                              style: AppTextStyles.bodyMedium().copyWith(
                                                                fontFamily:
                                                                'SF Pro Display',
                                                                fontSize: 16.0,
                                                                letterSpacing:
                                                                0.0,
                                                                fontWeight:
                                                                FontWeight
                                                                    .w600,
                                                                height: 1.5,
                                                              ),
                                                            ),
                                                            textAlign:
                                                                TextAlign.start,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          AppDivider(
                                            thickness: 15,
                                          ),
                                        ],
                                      );
                                    })
                                  );
                                },
                              ),
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryBackground,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(12.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    spacing: 12,
                                    children: [
                                      Expanded(
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: AppColors.lightGray,
                                            borderRadius:
                                                BorderRadius.circular(6.0),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: TextFormField(
                                                  controller: cubit.couponController,
                                                  autofocus: false,
                                                  textInputAction:
                                                      TextInputAction.done,
                                                  obscureText: false,
                                                  decoration: InputDecoration(
                                                    isDense: true,
                                                    labelStyle: AppTextStyles.labelMedium().copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      fontSize: 16.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                                    hintText: "enter_coupon_code".tr(),
                                                    hintStyle: AppTextStyles.labelMedium().copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      fontSize: 16.0,
                                                      letterSpacing: 0.16,
                                                      fontWeight:
                                                      FontWeight
                                                          .normal,
                                                    ),
                                                    errorStyle: AppTextStyles.bodyMedium().copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      color: AppColors.error,
                                                      fontSize: 14.0,
                                                      letterSpacing: 0.0,
                                                    ),
                                                    enabledBorder:
                                                        InputBorder.none,
                                                    focusedBorder:
                                                        InputBorder.none,
                                                    errorBorder:
                                                        InputBorder.none,
                                                    focusedErrorBorder:
                                                        InputBorder.none,
                                                    contentPadding:
                                                        EdgeInsetsDirectional.fromSTEB(
                                                          16.0,
                                                          14.0,
                                                          16.0,
                                                          14.0,
                                                        ),
                                                  ),
                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize: 16.0,
                                                    letterSpacing: 0.0,
                                                  ),
                                                  cursorColor: AppColors.primaryText,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 85,
                                                height: 55,
                                                child: Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0.0,
                                                        10.0,
                                                        15.0,
                                                        10.0,
                                                      ),
                                                  child: MainButton(
                                                    onPressed: () async {
                                                      if (cubit.couponController.text != '') {
                                                        cubit.applyCoupon(index: cubit.couponsList.indexWhere((e)=>e.code==cubit.couponController.text));
                                                      }
                                                      else{
                                                        AppToast.show(message: "enter_coupon_code".tr());
                                                      }
                                                      },
                                                    isLoading: state is ApplyCouponLoadingState,
                                                    text: "apply".tr(),
                                                    textStyle: AppTextStyles.bodyMedium().copyWith(
                                                      color: Colors.white,
                                                      fontSize: 16
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          cubit.getCoupons();
                                          context.push("/coupons");
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(),
                                          child: Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                  10.0,
                                                  4.0,
                                                  10.0,
                                                  4.0,
                                                ),
                                            child: Text( "home_view_all".tr(),
                                              textAlign: TextAlign.start,
                                              style: AppTextStyles.bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize: 16.0,
                                                letterSpacing: 0.16,
                                                fontWeight:
                                                FontWeight.normal,
                                                height: 1.5,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ]
                                  ),
                                ),
                              ),
                              AppDivider(thickness: 15,),
                              Container(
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
                                      Text( "payment_summary".tr(),
                                        textAlign: TextAlign.start,
                                        style: AppTextStyles
                                            .bodyMedium().copyWith(
                                          fontFamily: 'SF Pro Display',
                                          fontSize: 20.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          height: 1.5,
                                        )
                                      ),
                                      Padding(
                                        padding:
                                            EdgeInsetsDirectional.fromSTEB(
                                              0.0,
                                              13.0,
                                              0.0,
                                              12.0,
                                            ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Text("sub_total".tr(),
                                                textAlign: TextAlign.start,
                                                style:
                                                    AppTextStyles.bodyMedium().copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      fontSize: 17.0,
                                                      letterSpacing: 0.17,
                                                      fontWeight:
                                                      FontWeight.w500,
                                                      height: 1.5,
                                                    ),
                                              ),
                                            ),
                                            Text(
                                              formatPrice(
                                                divideBy100(
                                                 cubit.cartModel==null?"": cubit.cartModel!.totals.totalItems
                                                ),
                                               context,
                                              ),
                                              textAlign: TextAlign.start,
                                              style: AppTextStyles.bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize: 17.0,
                                                letterSpacing: 0.17,
                                                fontWeight:
                                                FontWeight.w500,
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
                                      if (cubit.cartModel != null && cubit.cartModel!.coupons.isNotEmpty)
                                        Builder(
                                          builder: (context) {
                                            final couponList = cubit.cartModel!.coupons;

                                            return Column(
                                              mainAxisSize: MainAxisSize.max,
                                              spacing: 4,
                                              children: List.generate(couponList.length, (
                                                couponListIndex,
                                              ) {
                                                final couponListItem =
                                                    couponList[couponListIndex];
                                                return Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.end,
                                                  children: [
                                                    Expanded(
                                                      child: RichText(
                                                        textScaler:
                                                            MediaQuery.of(
                                                              context,
                                                            ).textScaler,
                                                        text: TextSpan(
                                                          children: [
                                                            TextSpan(
                                                              text: "${"discount".tr()} : ",
                                                              style: AppTextStyles.bodyMedium().copyWith(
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
                                                            TextSpan(
                                                              text: couponListItem.code,
                                                              style: TextStyle(
                                                                fontFamily:
                                                                    'SF Pro Display',
                                                                color: AppColors.primaryText,
                                                                fontSize:
                                                                    16.0,
                                                              ),
                                                            ),
                                                          ],
                                                          style: AppTextStyles.bodyMedium().copyWith(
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
                                                        textAlign:
                                                            TextAlign.start,
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding:
                                                          EdgeInsetsDirectional.fromSTEB(
                                                            0.0,
                                                            0.0,
                                                            4.0,
                                                            0.0,
                                                          ),
                                                      child: InkWell(
                                                        onTap: () async {
                                                          cubit.removeCoupon(index: couponListIndex,code: couponListItem.code);
                                                        },
                                                        child: Text("remove".tr(),
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: AppTextStyles.bodyMedium().copyWith(
                                                            fontFamily:
                                                            'SF Pro Display',
                                                            color: AppColors.error,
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
                                                    Text(
                                                      '-${formatPrice(divideBy100(couponListItem.discount),context)}',
                                                      textAlign:
                                                          TextAlign.start,
                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                        fontFamily:
                                                        'SF Pro Display',
                                                        color: AppColors.success,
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
                                                );
                                              })
                                            );
                                          },
                                        ),
                                      if (cubit.cartModel != null &&  cubit .cartModel!.shippingPackages.isNotEmpty&&cubit .cartModel!.shippingPackages[0].shippingRates.isNotEmpty)
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                0.0,
                                                12.0,
                                                0.0,
                                                0.0,
                                              ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: Text("shipping".tr(),
                                                  textAlign: TextAlign.start,
                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily:
                                                    'SF Pro Display',
                                                    fontSize: 17.0,
                                                    letterSpacing: 0.17,
                                                    fontWeight:
                                                    FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                '+${formatPrice(divideBy100(cubit.cartModel!.totals.totalShipping), context)}',
                                                textAlign: TextAlign.start,
                                                style:AppTextStyles.bodyMedium().copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  color: AppColors.primaryText,
                                                  fontSize: 17.0,
                                                  letterSpacing: 0.17,
                                                  fontWeight:
                                                  FontWeight.w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      if (cubit.cartModel != null && cubit.cartModel!.shippingPackages.isNotEmpty)
                                        Builder(
                                          builder: (context) {
                                            final shippingRatesList = cubit.cartModel!.shippingPackages[0].shippingRates;
                                            return Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: List.generate(shippingRatesList.length, (shippingRatesListIndex,
                                              ) {
                                                final shippingRatesListItem = shippingRatesList[shippingRatesListIndex];
                                                return Padding(
                                                  padding:
                                                      EdgeInsetsDirectional.fromSTEB(
                                                        0.0,
                                                        1.0,
                                                        0.0,
                                                        0.0,
                                                      ),
                                                  child: InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      if (shippingRatesListItem.selected) {}
                                                    },
                                                    child: Container(
                                                      decoration:
                                                          BoxDecoration(),
                                                      child: Padding(
                                                        padding:
                                                            EdgeInsetsDirectional.fromSTEB(
                                                              0.0,
                                                              6.0,
                                                              0.0,
                                                              6.0,
                                                            ),
                                                        child: Row(
                                                          mainAxisSize:
                                                              MainAxisSize
                                                                  .max,
                                                          children: [
                                                            Builder(
                                                              builder: (context) {
                                                                if (shippingRatesListItem.selected) {
                                                                  return Container(
                                                                    width:
                                                                        18.0,
                                                                    height:
                                                                        18.0,
                                                                    decoration: BoxDecoration(
                                                                      color: AppColors.primary,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            6.0,
                                                                          ),
                                                                    ),
                                                                    alignment:
                                                                        AlignmentDirectional(
                                                                          0.0,
                                                                          0.0,
                                                                        ),
                                                                    child: Icon(
                                                                      Icons
                                                                          .done_rounded,
                                                                      color: Colors
                                                                          .white,
                                                                      size:
                                                                          12.0,
                                                                    ),
                                                                  );
                                                                } else {
                                                                  return Container(
                                                                    width:
                                                                        18.0,
                                                                    height:
                                                                        18.0,
                                                                    decoration: BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                            6.0,
                                                                          ),
                                                                      border: Border.all(
                                                                        color: AppColors.black20,
                                                                      ),
                                                                    ),
                                                                  );
                                                                }
                                                              },
                                                            ),
                                                            Padding(
                                                              padding:
                                                                  EdgeInsetsDirectional.fromSTEB(
                                                                    8.0,
                                                                    0.0,
                                                                    0.0,
                                                                    0.0,
                                                                  ),
                                                              child: Text(shippingRatesListItem.name,
                                                                textAlign:
                                                                    TextAlign
                                                                        .start,
                                                                style: AppTextStyles.bodyMedium().copyWith(
                                                                  fontFamily:
                                                                  'SF Pro Display',
                                                                  fontSize:
                                                                  14.0,
                                                                  letterSpacing:
                                                                  0.14,
                                                                  fontWeight:
                                                                  FontWeight
                                                                      .normal,
                                                                  height:
                                                                  1.5,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                );
                                              }),
                                            );
                                          },
                                        ),
                                      Padding(
                                        padding:
                                            EdgeInsetsDirectional.fromSTEB(
                                              0.0,
                                              12.0,
                                              0.0,
                                              12.0,
                                            ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Text("tax".tr(),
                                                textAlign: TextAlign.start,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize: 17.0,
                                                  letterSpacing: 0.17,
                                                  fontWeight:
                                                  FontWeight.w500,
                                                  height: 1.5,
                                                ),
                                              ),
                                            ),
                                            Text(
                                              cubit.cartModel==null?"": '+${formatPrice(divideBy100(cubit.cartModel!.totals.totalTax), context)}',
                                              textAlign: TextAlign.start,
                                              style: AppTextStyles.bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                color: AppColors.primaryText,
                                                fontSize: 17.0,
                                                letterSpacing: 0.17,
                                                fontWeight:
                                                FontWeight.w500,
                                                height: 1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Divider(
                                        height: 1.0,
                                        thickness: 1.0,
                                        color:  AppColors.black20,
                                      ),
                                      Padding(
                                        padding:
                                            EdgeInsetsDirectional.fromSTEB(
                                              0.0,
                                              16.0,
                                              0.0,
                                              0.0,
                                            ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.max,
                                          children: [
                                            Expanded(
                                              child: Text( "total_payment_amount".tr(),
                                                textAlign: TextAlign.start,
                                                style: AppTextStyles.bodyMedium().copyWith(
                                                      fontFamily:
                                                          'SF Pro Display',
                                                      fontSize: 17.0,
                                                      letterSpacing: 0.17,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      height: 1.5,
                                                    ),
                                              ),
                                            ),
                                            Text(cubit.cartModel==null?"":formatPrice(
                                                divideBy100(cubit.cartModel!.totals.totalPrice),
                                                context
                                              ),
                                              textAlign: TextAlign.start,
                                              style: AppTextStyles.bodyMedium().copyWith(
                                                    fontFamily:
                                                        'SF Pro Display',
                                                    color: AppColors.primaryText,
                                                    fontSize: 17.0,
                                                    letterSpacing: 0.17,
                                                    fontWeight:
                                                        FontWeight.w500,
                                                    height: 1.5,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              AppDivider(thickness: 15,),
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.primaryBackground,
                                ),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0,
                                    12.0,
                                    12.0,
                                    4.0,
                                  ),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text( "choose_payment".tr(),
                                        textAlign: TextAlign.start,
                                        style: AppTextStyles
                                            .bodyMedium()
                                            .copyWith(
                                              fontFamily: 'SF Pro Display',
                                              fontSize: 20.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              height: 1.5,
                                            ),
                                      ),
                                      Builder(
                                        builder: (context) {
                                          return Skeletonizer(
                                            enabled: cubit.paymentGatewaysList.isEmpty,
                                            effect: ShimmerEffect(
                                              baseColor: AppColors.black20,
                                              highlightColor: AppColors.black10,
                                              duration: const Duration(milliseconds: 1200),
                                            ),
                                            child: Column(
                                              children: List.generate(
                                                cubit.paymentGatewaysList.isEmpty ? 3 : cubit.paymentGatewaysList.length,
                                                    (index) {
                                                  final loading = cubit.paymentGatewaysList.isEmpty;
                                                  final item = loading ? null : cubit.paymentGatewaysList[index];

                                                  return Padding(
                                                    padding: const EdgeInsetsDirectional.fromSTEB(
                                                      0,
                                                      16,
                                                      0,
                                                      12,
                                                    ),
                                                    child: InkWell(
                                                      onTap: loading
                                                          ? null
                                                          : () {
                                                        cubit.changeSelectedPaymentGateway(item!.id);
                                                      },
                                                      child: Row(
                                                        children: [
                                                          /// Icon (will skeletonize automatically)
                                                          PaymentImageWidget(
                                                            id: loading ? '' : item!.id,
                                                          ),

                                                          Expanded(
                                                            child: Padding(
                                                              padding: const EdgeInsetsDirectional.only(start: 16),
                                                              child: Text(
                                                                loading ? 'Loading payment method' : item!.methodTitle,
                                                                style: AppTextStyles.bodyMedium().copyWith(
                                                                  fontSize: 16,
                                                                  fontWeight: FontWeight.w600,
                                                                ),
                                                              ),
                                                            ),
                                                          ),

                                                          /// Radio
                                                          RadioIndicator(
                                                            selected: loading
                                                                ? false
                                                                : cubit.selectedPaymentGateway == item!.id,
                                                          ),
                                                        ],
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
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(0.0, 1.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: AppColors.primaryBackground,
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(12.0),
                              child: MainButton(
                                onPressed:(){
                                  if(cubit.cartModel == null ) return;
                                  if(cubit.cartModel!.shippingAddress.address1==''||
                                      cubit.cartModel!.shippingAddress.city==''||
                                      cubit.cartModel!.shippingAddress.phone==''){
                                    AppToast.show(message: "please_add_shipping_address".tr());
                                    return;
                                  }
                                  if(cubit.selectedPaymentGateway ==""){
                                    AppToast.show(message: "select_payment_method".tr());
                                    return;
                                  }
                                  if(state is !CreateOrderLoadingState&&state is !PayWithPayMobLoadingState&&state is !PayWithTamaraLoadingState){
                                    if(cubit.selectedPaymentGateway == "paymob-pixel"){
                                      cubit.payWithPayMob();
                                    }
                                    else if(cubit.selectedPaymentGateway == "tamara-gateway"){
                                      cubit.startTamaraPayment(context);
                                    }
                                    else if(cubit.selectedPaymentGateway == "cod"){
                                      cubit.createOrder(isPaid: false);
                                    }

                                  }
                                },
                                text: "confirm_payment".tr(),
                                isLoading: state is CreateOrderLoadingState,
                              ),
                            ),
                          ),
                        ),
                        if(cubit.mainProcess||state is EditBillingAddressSLoadingState||state is EditShippingAddressSLoadingState||state is RemoveCouponLoadingState||state is ApplyCouponLoadingState||state is UpdateOrderLoadingState)
                          Container(
                            width: double.infinity,
                            height: double.infinity,
                            decoration: BoxDecoration(color: Color(0x19000000)),
                            child: Align(
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: CustomCircularProgressIndicator(),
                            ),
                          ),

                      ],
                    ),
                  );
                },
                listener: (context, state) {
                  final cubit = CartCubit.get(context);
                  if(state is CreateOrderSuccessState){
                    context.go("/success-order",
                        extra: {
                          "orderStatus" : cubit.orderModel!.status,
                          "orderId" : cubit.orderModel!.id.toString(),
                          "successPayment" : true
                        }
                    );
                    cubit.clearCartAfterOrder();

                  }
                  if(state is PayWithPayMobSuccessState){
                    context.push("/paymob-web",
                    extra: {
                      "url" : state.iframeUrl,
                      "isFromMyOrders" : false
                    }
                    );
                  }
                  if(state is PayWithTamaraSuccessState){
                    context.push("/tamara-web",
                        extra: {
                          "url" : state.url,
                          "isFromMyOrders" : false
                        }
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget paymentSkeletonItem() {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 16, 0, 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Container(
              height: 16,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/profile/widgets/no_address_widget.dart';

import '../../../models/cart_model.dart';

class MyAddressScreen extends StatelessWidget {
  const MyAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = SessionManager().currentUser!;
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        top: true,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.lightGray,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(isBack: true,title: "my_address".tr(),),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.lightGray,
                  ),
                  child: Builder(
                    builder: (context) {
                      if (('' != user.billing.firstName) &&
                          ('' !=user.billing.lastName) &&
                          ('' !=user.billing.address1) &&
                          ('' !=user.billing.city) &&
                          ('' !=user.billing.postcode) &&
                          ('' !=user.billing.country) &&
                          ('' !=user.billing.phone)) {
                        return ListView(
                          padding: EdgeInsets.fromLTRB(
                            0,
                            12.0,
                            0,
                            12.0,
                          ),
                          scrollDirection: Axis.vertical,
                          children: [
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.primaryBackground,
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional
                                    .fromSTEB(
                                    12.0, 7.0, 7.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 34.0,
                                      height: 34.0,
                                      decoration: BoxDecoration(
                                        color: AppColors.secondary,
                                        shape: BoxShape.circle,
                                      ),
                                      alignment:
                                      AlignmentDirectional(
                                          0.0, 0.0),
                                      child: Icon(
                                        Icons.location_on_rounded,
                                        color: AppColors.primary,
                                        size: 20.0,
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding:
                                        EdgeInsetsDirectional
                                            .fromSTEB(
                                            16.0,
                                            0.0,
                                            3.0,
                                            0.0),
                                        child: Column(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                          children: [
                                            Row(
                                              mainAxisSize:
                                              MainAxisSize
                                                  .max,
                                              children: [
                                                Expanded(
                                                  child: Text( "billing_address".tr(),
                                                    textAlign:
                                                    TextAlign
                                                        .start,
                                                    maxLines: 1,
                                                    style: AppTextStyles.bodyMedium()
                                                        .copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      fontSize:
                                                      17.0,
                                                      letterSpacing:
                                                      0.0,
                                                      fontWeight:
                                                      FontWeight.w500,
                                                      height:
                                                      1.5,
                                                    ),
                                                  ),
                                                ),
                                                Text( "default_text".tr(),
                                                  textAlign: TextAlign.end,
                                                  maxLines: 1,
                                                  style: AppTextStyles
                                                      .bodyMedium()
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
                                              ],
                                            ),
                                            Padding(
                                              padding:
                                              EdgeInsetsDirectional
                                                  .fromSTEB(
                                                  0.0,
                                                  6.0,
                                                  0.0,
                                                  4.0),
                                              child: Text(
                                                '${user.billing.address1}, ${'' != user.billing.address2 ? user.billing.address2 : ''}'
                                                    '${'' != user.billing.address2 ? ', ' : ''}${user.billing.city},'
                                                    ' ${user.billing.postcode}, ${'' != user.billing.state ? user.billing.state : ''}'
                                                    '${'' != user.billing.state ? ', ' : ''}${user.billing.country}',
                                                textAlign:
                                                TextAlign
                                                    .start,
                                                maxLines: 2,
                                                style: AppTextStyles.bodyMedium()
                                                    .copyWith(
                                                  fontFamily:
                                                  'SF Pro Display',
                                                  fontSize:
                                                  16.0,
                                                  letterSpacing:
                                                  0.0,
                                                  fontWeight:
                                                  FontWeight.normal,
                                                  height:
                                                  1.5,
                                                ),
                                              ),
                                            ),
                                            Text(user.billing.phone,
                                              textAlign:
                                              TextAlign.start,
                                              maxLines: 1,
                                              style: AppTextStyles.bodyMedium()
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
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () async {
                                        final address = SessionManager().currentUser!.billing;
                                        final email = SessionManager().currentUser!.email;
                                        context.push("/address",
                                            extra: {
                                              'isEditing': true,
                                              'isShipping': false,
                                              'address': Address(
                                                  firstName: address.firstName,
                                                  lastName: address.lastName,
                                                  phone: address.phone,
                                                  city:address.city,
                                                  address1: address.address1,
                                                  address2: address.address2,
                                                  postCode: address.postcode,
                                                  country: address.country,
                                                  state: address.state,
                                                  email: email)
                                            });
                                      },
                                      child: Container(
                                        decoration:
                                        BoxDecoration(),
                                        child: Padding(
                                          padding:
                                          EdgeInsets.all(5.0),
                                          child: ClipRRect(
                                            borderRadius:
                                            BorderRadius
                                                .circular(
                                                0.0),
                                            child:
                                            SvgPicture.asset(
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
                              ),
                            ),
                            const SizedBox(height: 12,),
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.primaryBackground,
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional
                                    .fromSTEB(
                                    12.0, 7.0, 7.0, 12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 34.0,
                                      height: 34.0,
                                      decoration: BoxDecoration(
                                        color: AppColors.secondary,
                                        shape: BoxShape.circle,
                                      ),
                                      alignment:
                                      AlignmentDirectional(
                                          0.0, 0.0),
                                      child: Icon(
                                        Icons.location_on_rounded,
                                        color: AppColors.primary,
                                        size: 20.0,
                                      ),
                                    ),
                                    Expanded(
                                      child: Padding(
                                        padding:
                                        EdgeInsetsDirectional
                                            .fromSTEB(
                                            16.0,
                                            0.0,
                                            3.0,
                                            0.0),
                                        child: Column(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          crossAxisAlignment:
                                          CrossAxisAlignment
                                              .start,
                                          children: [
                                            Row(
                                              mainAxisSize:
                                              MainAxisSize
                                                  .max,
                                              children: [
                                                Expanded(
                                                  child: Text("shipping_address".tr(),
                                                    textAlign:
                                                    TextAlign
                                                        .start,
                                                    maxLines: 1,
                                                    style: AppTextStyles.bodyMedium()
                                                        .copyWith(
                                                      fontFamily:
                                                      'SF Pro Display',
                                                      fontSize:
                                                      17.0,
                                                      letterSpacing:
                                                      0.0,
                                                      fontWeight:
                                                      FontWeight.w500,
                                                      height:
                                                      1.5,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            if (!(('' !=user.shipping.firstName) &&
                                                ('' != user.shipping.lastName) &&
                                                ('' != user.shipping.address1) &&
                                                ('' != user.shipping.city) &&
                                                ('' != user.shipping.postcode) &&
                                                ('' != user.shipping.country) &&
                                                ('' != user.shipping.phone)))
                                              InkWell(
                                                onTap: () {
                                                  final address = SessionManager().currentUser!.shipping;
                                                  final email = SessionManager().currentUser!.email;
                                                  context.push("/address",
                                                      extra: {
                                                        'isEditing': false,
                                                        'isShipping': true,
                                                        'address': Address(
                                                            firstName: address.firstName,
                                                            lastName: address.lastName,
                                                            phone: address.phone,
                                                            city:address.city,
                                                            address1: address.address1,
                                                            address2: address.address2,
                                                            postCode: address.postcode,
                                                            country: address.country,
                                                            state: address.state,
                                                            email: email)
                                                      });
                                                },
                                                child: Container(
                                                  decoration:
                                                  BoxDecoration(),
                                                  child: Padding(
                                                    padding: EdgeInsetsDirectional
                                                        .fromSTEB(
                                                        0.0,
                                                        6.0,
                                                        0.0,
                                                        4.0),
                                                    child: Text("add_shipping_address".tr(),
                                                      textAlign: TextAlign.start,
                                                      maxLines: 2,
                                                      style: AppTextStyles.bodyMedium()
                                                          .copyWith(
                                                        fontFamily:
                                                        'SF Pro Display',
                                                        fontSize:
                                                        16.0,
                                                        letterSpacing:
                                                        0.0,
                                                        fontWeight:
                                                        FontWeight.normal,
                                                        height:
                                                        1.5,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            if (('' != user.shipping.firstName) &&
                                                ('' != user.shipping.lastName) &&
                                                ('' != user.shipping.address1) &&
                                                ('' != user.shipping.city) &&
                                                ('' != user.shipping.postcode) &&
                                                ('' != user.shipping.country) &&
                                                ('' != user.shipping.phone))
                                              Padding(
                                                padding:
                                                EdgeInsetsDirectional
                                                    .fromSTEB(
                                                    0.0,
                                                    6.0,
                                                    0.0,
                                                    4.0),
                                                child: Text(
                                                  '${user.shipping.address1}, ${'' != user.shipping.address2 ?
                                                  user.shipping.address2 : ''}${'' != user.shipping.address2 ?
                                                  ', ' : ''}${user.shipping.city}, ${user.shipping.postcode},'
                                                      ' ${'' != user.shipping.state ? user.shipping.state : ''}'
                                                      '${'' != user.shipping.state ? ', ' : ''}${user.shipping.country}',
                                                  textAlign:
                                                  TextAlign
                                                      .start,
                                                  maxLines: 2,
                                                  style: AppTextStyles.bodyMedium()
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
                                              ),
                                            if ('' != user.shipping.phone)
                                              Text( user.shipping.phone,
                                                textAlign:
                                                TextAlign
                                                    .start,
                                                maxLines: 1,
                                                style: AppTextStyles.bodyMedium()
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
                                          ],
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      splashColor:
                                      Colors.transparent,
                                      focusColor:
                                      Colors.transparent,
                                      hoverColor:
                                      Colors.transparent,
                                      highlightColor:
                                      Colors.transparent,
                                      onTap: () async {
                                        final address = SessionManager().currentUser!.shipping;
                                        final email = SessionManager().currentUser!.email;
                                        context.push("/address",
                                            extra: {
                                              'isEditing': true,
                                              'isShipping': true,
                                              'address': Address(
                                                  firstName: address.firstName,
                                                  lastName: address.lastName,
                                                  phone: address.phone,
                                                  city:address.city,
                                                  address1: address.address1,
                                                  address2: address.address2,
                                                  postCode: address.postcode,
                                                  country: address.country,
                                                  state: address.state,
                                                  email: email)
                                            });
                                      },
                                      child: Container(
                                        decoration:
                                        BoxDecoration(),
                                        child: Padding(
                                          padding:
                                          EdgeInsets.all(5.0),
                                          child: ClipRRect(
                                            borderRadius:
                                            BorderRadius
                                                .circular(
                                                0.0),
                                            child:
                                            SvgPicture.asset(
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
                              ),
                            ),
                          ]
                        );
                      } else {
                        return NoAddressWidget();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

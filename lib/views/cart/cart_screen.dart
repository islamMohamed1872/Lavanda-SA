import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/cart/cart_states.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/views/cart/no_items_component.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/cart/widgets/cart_delete_widget.dart';
import 'package:lavanda/widgets/custom_circular_progress_indicator.dart';
import 'package:lavanda/widgets/main_button.dart';
import 'package:styled_divider/styled_divider.dart';

import '../../util/util.dart';

class CartScreen extends StatelessWidget {
  final bool? isBack;
  const CartScreen({super.key, this.isBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: BlocBuilder<CartCubit, CartStates>(
          builder: (context, state) {
            final cubit = CartCubit.get(context);
            // for(var item in cubit.cartModel!.shippingPackages){
            //   print(item.name);
            //   print(item.shippingRates.length);
            // }
            // print(cubit.cartModel!.shippingPackages);
            return ConditionalBuilder(
              condition: SessionManager().isLoggedIn,
              builder: (context) {
                return Stack(
                  children: [
                    Container(
                      color: AppColors.lightGray,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          CustomAppBar(isBack: isBack, title: "home_nav_cart".tr()),
                          Expanded(
                            child: ConditionalBuilder(
                              condition: cubit.cart.isNotEmpty,
                              builder: (context) => Stack(
                                children: [
                                  ListView(
                                    padding: EdgeInsets.fromLTRB(0, 12.0, 0, 108.0),
                                    scrollDirection: Axis.vertical,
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
                                                      alignment:
                                                          AlignmentDirectional(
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
                                                      style:
                                                          AppTextStyles.bodyMedium()
                                                              .copyWith(
                                                                fontFamily:
                                                                    'SF Pro Display',
                                                                fontSize: 14.0,
                                                                letterSpacing: 0.0,
                                                                fontWeight:
                                                                    FontWeight.w500,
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
                                                        color: AppColors.black30,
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
                                                      color: AppColors.black10,
                                                      shape: BoxShape.circle,
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          AlignmentDirectional(
                                                            0.0,
                                                            0.0,
                                                          ),
                                                      child: Icon(
                                                        Icons.payments_rounded,
                                                        color: AppColors.black40,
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
                                                      style:
                                                          AppTextStyles.bodyMedium()
                                                              .copyWith(
                                                                fontFamily:
                                                                    'SF Pro Display',
                                                                color: AppColors
                                                                    .secondaryText,
                                                                fontSize: 14.0,
                                                                letterSpacing: 0.0,
                                                                fontWeight:
                                                                    FontWeight.w500,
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
                                          final cartList = cubit.cart;

                                          return Column(
                                            mainAxisSize: MainAxisSize.max,
                                            spacing: 12,
                                            children: List.generate(cartList.length, (
                                              cartListIndex,
                                            ) {
                                              final cartListItem =
                                                  cartList[cartListIndex];
                                              return Container(
                                                width: double.infinity,
                                                decoration: BoxDecoration(
                                                  color:
                                                      AppColors.primaryBackground,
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
                                                              color:
                                                                  AppColors.black20,
                                                              width: 1.0,
                                                            ),
                                                          ),
                                                          child: Visibility(
                                                            visible:
                                                                ('' !=
                                                                cartListItem.image),
                                                            child: ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    16.0,
                                                                  ),
                                                              child: CachedNetworkImage(
                                                                fadeInDuration:
                                                                    Duration(
                                                                      milliseconds:
                                                                          200,
                                                                    ),
                                                                fadeOutDuration:
                                                                    Duration(
                                                                      milliseconds:
                                                                          200,
                                                                    ),
                                                                imageUrl:
                                                                    cartListItem
                                                                        .image,
                                                                width: 95.0,
                                                                height: 95.0,
                                                                fit: BoxFit.cover,
                                                                alignment:
                                                                    Alignment(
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
                                                                      fit: BoxFit
                                                                          .cover,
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
                                                              MainAxisAlignment
                                                                  .start,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              mainAxisSize:
                                                                  MainAxisSize.max,
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                    removeHtmlEntities(
                                                                      cartListItem
                                                                          .name,
                                                                    ),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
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
                                                                      height: 1.5,
                                                                    ),
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  onTap: () async {
                                                                    await showModalBottomSheet(
                                                                      isScrollControlled: true,
                                                                      backgroundColor: Colors.transparent,
                                                                      enableDrag: false,
                                                                      context: context,
                                                                      builder: (context) {
                                                                        return Padding(
                                                                          padding: MediaQuery.viewInsetsOf(context,),
                                                                          child: CartDeleteWidget(
                                                                            onTapYes: () {
                                                                              cubit.deleteCartItem(keyId: cartListItem.key,);
                                                                              Navigator.pop(context,);
                                                                            },
                                                                          ),
                                                                        );
                                                                      },
                                                                    );
                                                                  },
                                                                  child: Container(
                                                                    decoration:
                                                                        BoxDecoration(),
                                                                    child: Padding(
                                                                      padding:
                                                                          EdgeInsets.all(
                                                                            6.0,
                                                                          ),
                                                                      child: SvgPicture.asset(
                                                                        'assets/images/delete_account.svg',
                                                                        width: 20.0,
                                                                        height:
                                                                            20.0,
                                                                        fit: BoxFit
                                                                            .cover,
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
                                                              child: Text(
                                                                formatPrice(
                                                                  divideBy100(
                                                                    cartListItem
                                                                        .price,
                                                                  ),
                                                                  context,
                                                                ),
                                                                textAlign:
                                                                    TextAlign.start,
                                                                style: AppTextStyles.bodyMedium()
                                                                    .copyWith(
                                                                      fontFamily:
                                                                          'SF Pro Display',
                                                                      fontSize:
                                                                          16.0,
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
                                                              child: Row(
                                                                mainAxisSize:
                                                                    MainAxisSize
                                                                        .max,
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    child: Row(
                                                                      mainAxisSize:
                                                                          MainAxisSize
                                                                              .max,
                                                                      children: [
                                                                        Expanded(
                                                                          child: Column(
                                                                            mainAxisSize:
                                                                                MainAxisSize.max,
                                                                            crossAxisAlignment:
                                                                                CrossAxisAlignment.start,
                                                                            spacing:
                                                                                4,
                                                                            children: [
                                                                              RichText(
                                                                                textScaler: MediaQuery.of(
                                                                                  context,
                                                                                ).textScaler,
                                                                                text: TextSpan(
                                                                                  children: [
                                                                                    TextSpan(
                                                                                      text: "${"total".tr()} ",
                                                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                                                        fontFamily: 'SF Pro Display',
                                                                                        fontSize: 16.0,
                                                                                        letterSpacing: 0.0,
                                                                                        fontWeight: FontWeight.w600,
                                                                                        height: 1.5,
                                                                                      ),
                                                                                    ),
                                                                                    TextSpan(
                                                                                      text: formatPrice(
                                                                                        divideBy100(
                                                                                          cartListItem.totals.lineTotal,
                                                                                        ),
                                                                                        context,
                                                                                      ),
                                                                                      style: TextStyle(
                                                                                        fontFamily: 'SF Pro Display',
                                                                                        color: AppColors.primaryText,
                                                                                        fontWeight: FontWeight.w600,
                                                                                        fontSize: 16.0,
                                                                                        height: 1.5,
                                                                                      ),
                                                                                    ),
                                                                                  ],
                                                                                  style: AppTextStyles.bodyMedium().copyWith(
                                                                                    fontFamily: 'SF Pro Display',
                                                                                    fontSize: 16.0,
                                                                                    letterSpacing: 0.0,
                                                                                    fontWeight: FontWeight.w600,
                                                                                    height: 1.5,
                                                                                  ),
                                                                                ),
                                                                                textAlign:
                                                                                    TextAlign.start,
                                                                              ),
                                                                            ],
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  Builder(
                                                                    builder: (context) {
                                                                      final isUpdating = cubit.updatingItemKey.contains(cartListItem.key) &&
                                                                          state is UpdateCartLoadingState;

                                                                      final canDecrease = cartListItem.quantity > 1 && !isUpdating;

                                                                      return AbsorbPointer(
                                                                        absorbing: isUpdating,
                                                                        child: AnimatedScale(
                                                                          duration: const Duration(milliseconds: 150),
                                                                          scale: isUpdating ? 0.9 : 1,
                                                                          child: InkWell(
                                                                            onTap: canDecrease
                                                                                ? () {
                                                                              cubit.updateCartItem(
                                                                                id: cartListItem.id.toString(),
                                                                                quantity: (cartListItem.quantity - 1).toString(),
                                                                                keyId: cartListItem.key,
                                                                                index: cartListIndex
                                                                              );
                                                                            }
                                                                                : null,
                                                                            child: Container(
                                                                              padding: const EdgeInsets.all(4.0),
                                                                              decoration: BoxDecoration(
                                                                                color: AppColors.lightGray.withValues(alpha:
                                                                                    canDecrease ? 1 : 0.4),
                                                                                shape: BoxShape.circle,
                                                                              ),
                                                                              child: Padding(
                                                                                padding: const EdgeInsets.all(5.0),
                                                                                child: Icon(
                                                                                  Icons.remove,
                                                                                  color: canDecrease
                                                                                      ? AppColors.primary
                                                                                      : AppColors.primary.withValues(alpha: 0.3),
                                                                                  size: 18,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                  ),
                                                                  Padding(
                                                                    padding:
                                                                        EdgeInsetsDirectional.fromSTEB(
                                                                          10.0,
                                                                          0.0,
                                                                          10.0,
                                                                          0.0,
                                                                        ),
                                                                    child: Text(
                                                                      cartListItem
                                                                          .quantity
                                                                          .toString(),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      style: AppTextStyles.bodyMedium().copyWith(
                                                                        fontFamily:
                                                                            'SF Pro Display',
                                                                        fontSize:
                                                                            15.0,
                                                                        letterSpacing:
                                                                            0.0,
                                                                        fontWeight:
                                                                            FontWeight
                                                                                .w500,
                                                                        height: 1.5,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  Builder(
                                                                    builder: (context) {
                                                                      final isUpdating = cubit.updatingItemKey.contains(cartListItem.key) &&
                                                                              state is UpdateCartLoadingState;
                                                                      return AbsorbPointer(
                                                                        absorbing: isUpdating,
                                                                        child: AnimatedScale(
                                                                          duration: const Duration(milliseconds: 150),
                                                                          scale: isUpdating ? 0.9 : 1,
                                                                          child: InkWell(
                                                                            onTap: () {
                                                                              cubit.updateCartItem(
                                                                                id: cartListItem.id.toString(),
                                                                                quantity: (cartListItem.quantity + 1).toString(),
                                                                                keyId: cartListItem.key,
                                                                                  index: cartListIndex
                                                                              );
                                                                            },
                                                                            child: Padding(
                                                                              padding: const EdgeInsets.all(4.0),
                                                                              child: Container(
                                                                                decoration: BoxDecoration(
                                                                                  color: AppColors.lightGray.withValues(alpha:isUpdating ? 0.5 : 1),
                                                                                  shape: BoxShape.circle,
                                                                                ),
                                                                                child: Padding(
                                                                                  padding: const EdgeInsets.all(6.0),
                                                                                  child: Icon(
                                                                                    Icons.add,
                                                                                    color: isUpdating
                                                                                        ? AppColors.primary.withValues(alpha: 0.4)
                                                                                        : AppColors.primary,
                                                                                    size: 18,
                                                                                  ),
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    }
                                                                  )                                                            ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            }),
                                          );
                                        },
                                      ),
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
                                            color: AppColors.primaryBackground,
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(12.0),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.max,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  "payment_summary".tr(),
                                                  textAlign: TextAlign.start,
                                                  style: AppTextStyles.bodyMedium()
                                                      .copyWith(
                                                        fontFamily:
                                                            'SF Pro Display',
                                                        fontSize: 20.0,
                                                        letterSpacing: 0.0,
                                                        fontWeight: FontWeight.bold,
                                                        height: 1.5,
                                                      ),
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
                                                        child: Text(
                                                          "sub_total".tr(),
                                                          textAlign:
                                                              TextAlign.start,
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
                                                      ),
                                                      Text(cubit
                                                          .cartModel==null?"":
                                                        formatPrice(
                                                          divideBy100(
                                                            cubit
                                                                .cartModel!
                                                                .totals.totalItems
                                                                .toString(),
                                                          ),
                                                          context,
                                                        ),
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
                                                    ],
                                                  ),
                                                ),
                                                Divider(
                                                  height: 1.0,
                                                  thickness: 1.0,
                                                  color: AppColors.black20,
                                                ),
                                                if (cubit.cartModel != null && cubit.cartModel!.coupons .isNotEmpty)
                                                  Builder(
                                                    builder: (context) {
                                                      final couponeList =  cubit.cartModel!.coupons;
                                                      return Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        spacing: 4,
                                                        children: List.generate(couponeList.length, (
                                                          couponeListIndex,
                                                        ) {
                                                          final couponeListItem =
                                                              couponeList[couponeListIndex];
                                                          return Row(
                                                            mainAxisSize:
                                                                MainAxisSize.max,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .end,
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
                                                                        text: "discount"
                                                                            .tr(),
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
                                                                        text: couponeListItem
                                                                            .code,
                                                                        style: TextStyle(
                                                                          fontFamily:
                                                                              'SF Pro Display',
                                                                          color: AppColors
                                                                              .primaryText,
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
                                                                      height: 1.5,
                                                                    ),
                                                                  ),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .start,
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

                                                                  },
                                                                  child: Text(
                                                                    "remove".tr(),
                                                                    textAlign:
                                                                        TextAlign
                                                                            .start,
                                                                    style: AppTextStyles.bodyMedium().copyWith(
                                                                      fontFamily:
                                                                          'SF Pro Display',
                                                                      color:
                                                                          AppColors
                                                                              .error,
                                                                      fontSize:
                                                                          17.0,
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
                                                              Text(
                                                                '-${formatPrice(divideBy100(cubit.cartModel!.totals.totalDiscount), context)}',
                                                                textAlign:
                                                                    TextAlign.start,
                                                                style: AppTextStyles.bodyMedium()
                                                                    .copyWith(
                                                                      fontFamily:
                                                                          'SF Pro Display',
                                                                      color: AppColors
                                                                          .success,
                                                                      fontSize:
                                                                          17.0,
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
                                                        }),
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
                                                      mainAxisSize:
                                                          MainAxisSize.max,
                                                      children: [
                                                        Expanded(
                                                          child: Text(
                                                            "shipping".tr(),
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
                                                        ),
                                                        Text(
                                                          '+${formatPrice(divideBy100(cubit.cartModel!.totals.totalShipping), context)}',
                                                          textAlign:
                                                              TextAlign.start,
                                                          style: AppTextStyles.bodyMedium()
                                                              .copyWith(
                                                                fontFamily:
                                                                    'SF Pro Display',
                                                                color: AppColors
                                                                    .primaryText,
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
                                                if (cubit.cartModel != null &&
                                                    cubit
                                                        .cartModel!
                                                        .shippingPackages
                                                        .isNotEmpty&&cubit
                                                    .cartModel!
                                                    .shippingPackages[0].shippingRates.isNotEmpty)
                                                  Builder(
                                                    builder: (context) {
                                                      final shippingRatesList = cubit.cartModel!.shippingPackages;
                                                      return Column(
                                                        mainAxisSize:
                                                            MainAxisSize.max,
                                                        children: List.generate(shippingRatesList.length, (
                                                          shippingRatesListIndex,
                                                        ) {
                                                          final shippingRatesListItem = shippingRatesList[0].shippingRates[shippingRatesListIndex];
                                                          return Padding(
                                                            padding:
                                                                EdgeInsetsDirectional.fromSTEB(
                                                                  0.0,
                                                                  1.0,
                                                                  0.0,
                                                                  0.0,
                                                                ),
                                                            child: InkWell(
                                                              onTap: () async {
                                                                if (shippingRatesListItem.selected) {

                                                                }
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
                                                                          if (shippingRatesListItem
                                                                              .selected) {
                                                                            return Container(
                                                                              width:
                                                                                  18.0,
                                                                              height:
                                                                                  18.0,
                                                                              decoration: BoxDecoration(
                                                                                color:
                                                                                    AppColors.primary,
                                                                                borderRadius: BorderRadius.circular(
                                                                                  6.0,
                                                                                ),
                                                                              ),
                                                                              alignment: AlignmentDirectional(
                                                                                0.0,
                                                                                0.0,
                                                                              ),
                                                                              child: Icon(
                                                                                Icons.done_rounded,
                                                                                color:
                                                                                    Colors.white,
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
                                                                                borderRadius: BorderRadius.circular(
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
                                                                        child: Text(
                                                                          shippingRatesListItem
                                                                              .name,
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
                                                                                FontWeight.normal,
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
                                                        child: Text(
                                                          "tax".tr(),
                                                          textAlign:
                                                              TextAlign.start,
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
                                                      ),
                                                      Text(cubit.cartModel==null?"":
                                                        '+${formatPrice(divideBy100(cubit.cartModel!.totals.totalTax), context)}',
                                                        textAlign: TextAlign.start,
                                                        style: AppTextStyles.bodyMedium()
                                                            .copyWith(
                                                              fontFamily:
                                                                  'SF Pro Display',
                                                              color: AppColors
                                                                  .primaryText,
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
                                                        child: Text(
                                                          "total_payment_amount"
                                                              .tr(),
                                                          textAlign:
                                                              TextAlign.start,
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
                                                      ),
                                                      Text(
                                                        cubit.cartModel==null?"":
                                                        formatPrice(
                                                          divideBy100(
                                                            cubit
                                                                .cartModel!
                                                                .totals
                                                                .totalPrice,
                                                          ),
                                                          context,
                                                        ),
                                                        textAlign: TextAlign.start,
                                                        style: AppTextStyles.bodyMedium()
                                                            .copyWith(
                                                              fontFamily:
                                                                  'SF Pro Display',
                                                              color: AppColors
                                                                  .primaryText,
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
                                      ),
                                    ],
                                  ),
                                  if(cubit.cart.isNotEmpty)
                                  Align(
                                    alignment: AlignmentGeometry.bottomCenter,
                                    child: Visibility(
                                      visible: cubit.cart.isNotEmpty,
                                      child: Container(
                                        width: double.infinity,
                                        color: AppColors.primaryBackground,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 20,
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    "grand_total".tr(),
                                                    style: AppTextStyles.bodyMedium()
                                                        .copyWith(
                                                          color:
                                                              AppColors.secondaryText,
                                                        ),
                                                  ),
                                                  Text(
                                                    cubit.cartModel==null?"":
                                                    formatPrice(
                                                      divideBy100(
                                                        cubit
                                                            .cartModel!
                                                            .totals
                                                            .totalPrice,
                                                      ),
                                                      context,
                                                    ),
                                                    style: AppTextStyles.bodyMedium()
                                                        .copyWith(
                                                          fontSize: 18,
                                                          fontWeight: FontWeight.w600,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            MainButton(
                                              width: 180.w,
                                              onPressed: () {
                                                context.push("/checkout");
                                              },
                                              text: "proceed_to_payment".tr(),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              fallback: (context) => Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  top: 100.0,
                                ),
                                child: NoItemsComponent(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (cubit.mainProcess)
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
                );
              },
              fallback: (context) =>  Column(
                spacing: 150.h,
                children: [
                  CustomAppBar(isBack: isBack, title: "home_nav_cart".tr()),
                  NoItemsComponent(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

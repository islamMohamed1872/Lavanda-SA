import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/controllers/product/product_states.dart';
import 'package:lavanda/models/product_model.dart';
import 'package:lavanda/util/util.dart';
import 'package:lavanda/views/home/widgets/product_widget.dart';
import 'package:lavanda/views/product/widgets/html_convert.dart';
import 'package:lavanda/views/product/widgets/review_component.dart';
import 'package:lavanda/widgets/app_divider.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProductDetailsWidget extends StatelessWidget {
  final ProductModel product;
  const ProductDetailsWidget({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit,ProductStates>(
      builder: (context,state) {
        final cubit = ProductCubit.get(context);
        return Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
              child: Container(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 20.0, 12.0, 20.0),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.primaryBackground,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Text(product.name,
                      textAlign: TextAlign.start,
                      maxLines: 2,
                      style: AppTextStyles.bodyMedium().copyWith(
                        fontFamily: 'SF Pro Display',
                        fontSize: 20.0,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.bold,
                        height: 1.5,
                      ),
                    ),
                    Wrap(
                      spacing: 16.0,
                      runSpacing: 6.0,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(formatPrice(product.price, context),
                          textAlign: TextAlign.start,
                          style: AppTextStyles.bodyMedium().copyWith(
                            fontFamily: 'SF Pro Display',
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                        if (product.onSale&&
                            ('' !=
                                product.regularPrice))
                          Text(formatPrice(product.price, context),
                            textAlign: TextAlign.start,
                            style: AppTextStyles
                                .bodyMedium().copyWith(
                              fontFamily: 'SF Pro Display',
                              color: AppColors.secondaryText,
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                              decoration: TextDecoration.lineThrough,
                              height: 1.5,
                            ),
                          ),
                        if (product.onSale &&
                            '' !=
                                product.regularPrice)
                          RichText(
                            textScaler: MediaQuery.of(context).textScaler,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: (100 *
                                      ((double.parse(product.regularPrice)) -
                                          (double.parse(product.price))) ~/
                                      (double.parse(product.regularPrice)))
                                      .toString(),
                                  style: TextStyle(
                                    fontFamily: 'SF Pro Display',
                                    color: AppColors.success,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.0,
                                    height: 1.5,
                                  ),
                                ),
                                TextSpan(
                                  text: " ${"off".tr()}",
                                  style: TextStyle(
                                    fontFamily: 'SF Pro Display',
                                    color: AppColors.success,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16.0,
                                    height: 1.5,
                                  ),
                                )
                              ],
                              style: AppTextStyles
                                  .bodyMedium().copyWith(
                                fontFamily: 'SF Pro Display',
                                color: AppColors.success,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                height: 1.5,
                              ),
                            ),
                            textAlign: TextAlign.start,
                          ),
                      ]
                    ),
                    if ('0' != product.ratingCount.toString())
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        spacing: 6,
                        children: [
                          RatingBarIndicator(
                            itemBuilder: (context, index) => Icon(
                              Icons.star_rounded,
                              color: AppColors.warning,
                            ),
                            direction: Axis.horizontal,
                            rating: double.parse(product.averageRating),
                            unratedColor: AppColors.black20,
                            itemCount: 5,
                            itemSize: 14.0,
                          ),
                          RichText(
                            textScaler: MediaQuery.of(context).textScaler,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: product.ratingCount.toString(),
                                  style: AppTextStyles
                                      .bodyMedium().copyWith(
                                    fontFamily: 'SF Pro Display',
                                    color: AppColors
                                        .secondaryText,
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    height: 1.5,
                                  ),
                                ),
                                TextSpan(
                                  text: " ",
                                ),
                                TextSpan(
                                  text: "reviews".tr(),
                                  style: TextStyle(
                                    fontFamily: 'SF Pro Display',
                                    color: AppColors
                                        .secondaryText,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14.0,
                                    height: 0.5,
                                  ),
                                )
                              ],
                              style: AppTextStyles
                                  .bodyMedium().copyWith(
                                fontFamily: 'SF Pro Display',
                                color: AppColors
                                    .secondaryText,
                                fontSize: 14.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                                height: 1.5,
                              ),
                            ),
                            textAlign: TextAlign.start,
                          ),
                        ],
                      ),
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        if ('' != product.sku)
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                  Expanded(
                                    child: Text(product.sku,
                                      textAlign: TextAlign.start,
                                      style: AppTextStyles
                                          .bodyMedium().copyWith(
                                        fontFamily: 'SF Pro Display',
                                        fontSize: 13.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        Builder(
                          builder: (context) {
                            if ('outofstock' ==product.stockStatus) {
                              return Text("out_of_stock".tr(),
                                textAlign: TextAlign.start,
                                style: AppTextStyles
                                    .bodyMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  color: AppColors.error,
                                  fontSize: 17.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  height: 1.5,
                                ),
                              );
                            } else if (product.manageStock == true &&
                                true == product.backordersAllowed&&
                                'notify' == product.backorders) {
                              return Text("available_on_backorder".tr(),
                                textAlign: TextAlign.start,
                                style: AppTextStyles
                                    .bodyMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  color: AppColors.primary,
                                  fontSize: 17.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  height: 1.5,
                                )
                              );
                            } else if (true == product.manageStock &&
                                (false ==product.backordersAllowed)) {
                              return RichText(
                                textScaler: MediaQuery.of(context).textScaler,
                                text: TextSpan(
                                  children: [
                                    TextSpan(text: "availability".tr(),
                                      style: AppTextStyles
                                          .bodyMedium().copyWith(
                                        fontFamily: 'SF Pro Display',
                                        color: AppColors
                                            .primaryText,
                                        fontSize: 17.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        height: 1.5,
                                      ),
                                    ),
                                    TextSpan(
                                      text: product.stockQuantity==null?"0":product.stockQuantity.toString(),
                                      style: TextStyle(
                                        fontFamily: 'SF Pro Display',
                                        color:
                                        AppColors.primary,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 17.0,
                                        height: 1.5,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "in_stock".tr(),
                                      style: TextStyle(
                                        fontFamily: 'SF Pro Display',
                                        color:
                                        AppColors.primary,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 17.0,
                                        height: 1.5,
                                      ),
                                    )
                                  ],
                                  style: AppTextStyles
                                      .bodyMedium().copyWith(
                                    fontFamily: 'SF Pro Display',
                                    color:
                                    AppColors.primary,
                                    fontSize: 17.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    height: 1.5,
                                  ),
                                ),
                                textAlign: TextAlign.start,
                              );
                            } else {
                              return Container(
                                decoration: BoxDecoration(),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            AppDivider(),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primaryBackground,
              ),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(12.0, 20.0, 12.0, 20.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      spacing: 20,
                      children: [
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            cubit.changeDataTapIndex(0);
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Builder(
                                  builder: (context) {
                                    if (cubit.dataTapIndex == 0) {
                                      return Text("description".tr(),
                                        textAlign: TextAlign.start,
                                        maxLines: 1,
                                        style: AppTextStyles.bodyMedium()
                                            .copyWith(
                                          fontFamily: 'SF Pro Display',
                                          fontSize: 16.0,
                                          letterSpacing: 0.16,
                                          fontWeight: FontWeight.w600,
                                          height: 1.5,
                                        ),
                                      );
                                    } else {
                                      return Text("description".tr(),
                                        textAlign: TextAlign.start,
                                        maxLines: 1,
                                        style: AppTextStyles.bodyMedium()
                                            .copyWith(
                                          fontFamily: 'SF Pro Display',
                                          color: AppColors
                                              .secondaryText,
                                          fontSize: 16.0,
                                          letterSpacing: 0.16,
                                          fontWeight: FontWeight.normal,
                                          height: 1.5,
                                        ),
                                      );
                                    }
                                  },
                                ),
                                if (cubit.dataTapIndex == 0)
                                  Container(
                                    width: 82.0,
                                    height: 1.5,
                                    decoration: BoxDecoration(
                                      color: cubit.dataTapIndex == 0
                                          ? AppColors.primary
                                          : Color(0x00000000),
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
                            cubit.changeDataTapIndex(1);
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Visibility(
                              visible: '' != product.shortDescription,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Builder(
                                    builder: (context) {
                                      if (cubit.dataTapIndex == 1) {
                                        return Text("information".tr(),
                                          textAlign: TextAlign.start,
                                          maxLines: 1,
                                          style: AppTextStyles.bodyMedium()
                                              .copyWith(
                                            fontFamily: 'SF Pro Display',
                                            fontSize: 16.0,
                                            letterSpacing: 0.16,
                                            fontWeight: FontWeight.w600,

                                            height: 1.5,
                                          ),
                                        );
                                      } else {
                                        return Text("information".tr(),
                                          textAlign: TextAlign.start,
                                          maxLines: 1,
                                          style: AppTextStyles.bodyMedium()
                                              .copyWith(
                                            fontFamily: 'SF Pro Display',
                                            color:
                                            AppColors
                                                .secondaryText,
                                            fontSize: 16.0,
                                            letterSpacing: 0.16,
                                            fontWeight: FontWeight.normal,

                                            height: 1.5,
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  if (cubit.dataTapIndex == 1)
                                    Container(
                                      width: 82.0,
                                      height: 1.5,
                                      decoration: BoxDecoration(
                                        color: cubit.dataTapIndex == 1
                                            ? AppColors.primary
                                            : Color(0x00000000),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                      child: HtmlConvert(
                        text: cubit.dataTapIndex == 0
                            ? product.description
                            : product.shortDescription,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if ('0' !=product.ratingCount.toString())
              Container(
                decoration: BoxDecoration(),
                child: Padding(
                  padding:
                  EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBackground,
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          12.0, 20.0, 12.0, 20.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 15,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                            spacing: 8,
                            children: [
                              Text("reviews".tr(),
                                textAlign: TextAlign.start,
                                style: AppTextStyles.bodyMedium()
                                    .copyWith(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,

                                  height: 1.5,
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  if(cubit.reviews.isNotEmpty){
                                    context.push(
                                        "/reviews",
                                        extra: {
                                          "reviewsList" : cubit.reviews,
                                          "averageRating" : product.averageRating,
                                        }
                                    );
                                  }
                                },
                                child: Container(
                                  height: 29.0,
                                  decoration: BoxDecoration(
                                    color: AppColors
                                        .black10,
                                    borderRadius:
                                    BorderRadius.circular(30.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 10.0, 0.0),
                                    child: Text("home_view_all".tr(),
                                      textAlign: TextAlign.start,
                                      style: AppTextStyles.bodyMedium()
                                          .copyWith(
                                        fontFamily: 'SF Pro Display',
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,

                                        height: 1.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ]
                          ),
                          Builder(
                            builder: (context) {
                              final cubit = ProductCubit.get(context);
                              final isLoading = cubit.reviews.isEmpty;
                              final reviewList = isLoading
                                  ? List.generate(1, (_) => null) // fake placeholders
                                  : cubit.reviews.take(2).toList();

                              return Skeletonizer(
                                enabled: isLoading,
                                effect: ShimmerEffect(
                                  baseColor: AppColors.black20,
                                  highlightColor: AppColors.black10,
                                  duration: const Duration(milliseconds: 1200),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: List.generate(reviewList.length, (index) {
                                    final item = reviewList[index];
                                    final loading = isLoading;

                                    return ReviewComponent(
                                      key: ValueKey(index),
                                      image: loading ? "" : item!.reviewerAvatarUrls["96"],
                                      name: loading ? "Loading name" : item!.reviewer,
                                      createdAt: loading ? "Loading date" : item!.dateCreated.toString(),
                                      rate: loading ? 5.0 : double.parse(item!.rating.toString()),
                                      description: loading ? "Loading review content..." : item!.review,
                                      isDivider: index != 1,
                                    );
                                  }),
                                ),
                              );
                            },
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            if (product.upsellIds.isNotEmpty)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBackground,
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding:
                          EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 16.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("up_to_sell".tr(),
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                style: AppTextStyles.bodyMedium()
                                    .copyWith(
                                  fontFamily: 'SF Pro Display',
                                  color:
                                  AppColors.primaryText,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,

                                  height: 1.5,
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  HomeCubit.get(context).setActiveList(cubit.upSellProducts, null);
                                  context.push("/home-expanded-products",
                                      extra: {
                                        "title" : "up_to_sell".tr()
                                  }
                                  );
                                },
                                child: Container(
                                  height: 29.0,
                                  decoration: BoxDecoration(
                                    color: AppColors.black10,
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 10.0, 0.0),
                                    child: Text("home_view_all".tr(),
                                      textAlign: TextAlign.start,
                                      style: AppTextStyles.bodyMedium()
                                          .copyWith(
                                        fontFamily: 'SF Pro Display',
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,

                                        height: 1.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(),
                          child: Builder(
                            builder: (context) {
                              final upSellIdsList =
                              cubit.upSellProducts.take(6).toList();
                              return Skeletonizer(
                                enabled: upSellIdsList.isEmpty,
                                effect: ShimmerEffect(
                                  baseColor: AppColors.black20,
                                  highlightColor: AppColors.black10,
                                  duration: const Duration(milliseconds: 1200),
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Row(
                                    children: List.generate(
                                      upSellIdsList.isEmpty ? 3 : upSellIdsList.length,
                                          (index) {
                                        final loading = upSellIdsList.isEmpty;
                                        final item = loading ? null : upSellIdsList[index];

                                        return Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 5),
                                          child: ProductWidget(
                                            getRelatedAndUpsell: false,
                                            product: item,
                                            width: 190,
                                            height: 300,
                                            showImage: true,
                                            image: loading
                                                ? ""
                                                : (item!.images.isNotEmpty ? item.images[0].src : ""),
                                            review: loading ? "0" : item!.ratingCount.toString(),
                                            onSale: loading ? false : item!.onSale,
                                            regularPrice: loading ? "" : item!.regularPrice,
                                            price: loading ? "0" : item!.price,
                                            name: loading ? "Loading product" : item!.name,
                                            isInFavourite: false,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            if (product.relatedIds.isNotEmpty)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 0.0),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBackground,
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding:
                          EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 16.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("related_products".tr(),
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                style: AppTextStyles.bodyMedium()
                                    .copyWith(
                                  fontFamily: 'SF Pro Display',
                                  color:
                                  AppColors.primaryText,
                                  fontSize: 20.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,

                                  height: 1.5,
                                ),
                              ),
                              InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  HomeCubit.get(context).setActiveList(cubit.relatedProducts, null);
                                  context.push("/home-expanded-products",
                                      extra: {
                                        "title" : "related_products".tr()
                                      }
                                  );
                                },
                                child: Container(
                                  height: 29.0,
                                  decoration: BoxDecoration(
                                    color: AppColors.black10,
                                    borderRadius: BorderRadius.circular(30.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 0.0, 10.0, 0.0),
                                    child: Text("home_view_all".tr(),
                                      textAlign: TextAlign.start,
                                      style: AppTextStyles.bodyMedium()
                                          .copyWith(
                                        fontFamily: 'SF Pro Display',
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,

                                        height: 1.0,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(),
                          child: Builder(
                            builder: (context) {
                              final relatedIdsList =
                              cubit.relatedProducts.take(6).toList();
                              // print(cubit.relatedProducts);
                              // print("relatedIdsList $relatedIdsList");
                              return Skeletonizer(
                                enabled: relatedIdsList.isEmpty,
                                effect: ShimmerEffect(
                                  baseColor: AppColors.black20,
                                  highlightColor: AppColors.black10,
                                  duration: const Duration(milliseconds: 1200),
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Row(
                                    children: List.generate(
                                      relatedIdsList.isEmpty ? 3 : relatedIdsList.length,
                                          (index) {
                                        final loading = relatedIdsList.isEmpty;
                                        final item = loading ? null : relatedIdsList[index];

                                        return Padding(
                                          padding: const EdgeInsets.symmetric(horizontal: 5),
                                          child: ProductWidget(
                                            getRelatedAndUpsell: false,
                                            product: item,
                                            width: 190,
                                            height: 300,
                                            showImage: true,
                                            image: loading
                                                ? ""
                                                : (item!.images.isNotEmpty ? item.images[0].src : ""),
                                            review: loading ? "0" : item!.ratingCount.toString(),
                                            onSale: loading ? false : item!.onSale,
                                            regularPrice: loading ? "" : item!.regularPrice,
                                            price: loading ? "0" : item!.price,
                                            name: loading ? "Loading product" : item!.name,
                                            isInFavourite: false,
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            SizedBox(
              height: 100,
            ),
          ],
        );
      }
    );
  }

}

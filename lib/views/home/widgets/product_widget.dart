import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/models/product_model.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/util/util.dart';

import '../../../util/app_toast.dart';

class ProductWidget extends StatelessWidget {
  final double? width;
  final double height;
  final bool? hasNoBorder;
  final bool showImage;
  final String image;
  final String review;
  final bool onSale;
  final String regularPrice;
  final String price;
  final String name;
  final ProductModel? product;
  final bool isInFavourite;
  final bool? getRelatedAndUpsell;
  const ProductWidget({super.key, required this.width, required this.height, this.hasNoBorder,required this.showImage, required this.image, required this.review, required this.onSale, required this.regularPrice, required this.price, required this.name, required this.isInFavourite, required this.product, this.getRelatedAndUpsell});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        if(product!=null){
          final cubit = ProductCubit.get(context);
          if(getRelatedAndUpsell!=false){
            cubit.getRelatedProducts(product: product!);
          }
          cubit.loadCartOnStart();
          cubit.getReviews(productId: product!.id);
          context.push(
              "/products-details",
              extra: {
                'product': product,
              }
          );
        }
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.primaryBackground,
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: hasNoBorder == true
                ? Colors.transparent
                : AppColors.black20,
            width: hasNoBorder == true ? 0.0 : 1.0,
          ),
        ),
        child: Stack(
          children: [
            Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showImage)
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(0.0),
                        bottomRight: Radius.circular(0.0),
                        topLeft: Radius.circular(12.0),
                        topRight: Radius.circular(12.0),
                      ),
                      child: _buildSafeProductImage(),
                    ),
                  ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                      12.0, 12.0, 12.0, 15.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      if (('0' != review) || onSale)
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          spacing: 4,
                          children: [
                            if ('0' != review)
                              ClipRRect(
                                borderRadius: BorderRadius.circular(0.0),
                                child: SvgPicture.asset(
                                  'assets/images/rating.svg',
                                  width: 12.0,
                                  height: 12.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            if ('0' != review)
                              Text(
                                review,
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                style: AppTextStyles
                                    .bodyMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: 12.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  height: 1.0,
                                ),
                              ),
                            if ('0' != review)
                              Expanded(
                                child: Text(
                                  "reviews".tr(),
                                  textAlign: TextAlign.start,
                                  maxLines: 1,
                                  style: AppTextStyles
                                      .bodyMedium().copyWith(
                                    fontFamily: 'SF Pro Display',
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    height: 1.0,
                                  ),
                                ),
                              ),
                            if (('' != regularPrice) &&
                                onSale)
                              RichText(
                                textScaler:
                                MediaQuery.of(context).textScaler,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: "${(100 *
                                          ((double.parse((regularPrice))) -
                                              (double.parse((price)))) ~/
                                          (double.parse((regularPrice))))}% ",
                                      style: AppTextStyles
                                          .bodyMedium().copyWith(
                                        fontFamily: 'SF Pro Display',
                                        color: AppColors
                                            .success,
                                        fontSize: 14.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        height: 1.2,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "off".tr(),
                                      style: TextStyle(
                                        color:
                                        AppColors
                                            .success,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14.0,
                                        height: 1.2,
                                      ),
                                    )
                                  ],
                                  style: AppTextStyles
                                      .bodyMedium().copyWith(
                                    fontFamily: 'SF Pro Display',
                                    color:
                                    AppColors
                                        .success,
                                    fontSize: 14.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    height: 1.2,
                                  ),
                                ),
                                textAlign: TextAlign.end,
                                maxLines: 1,
                              ),
                          ]
                        ),
                      Text(
                        removeHtmlEntities(name),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        style: AppTextStyles
                            .bodyMedium().copyWith(
                          fontFamily: 'SF Pro Display',
                          fontSize: 16.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          height: 1.5,
                        ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        spacing: 4,
                        children: [
                          Flexible(
                            child: AutoSizeText(
                              formatPrice(price, context),
                              textAlign: TextAlign.start,
                              maxLines: 1,
                              minFontSize: 12.0,
                              style: AppTextStyles
                                  .bodyMedium().copyWith(
                                fontFamily: 'SF Pro Display',
                                fontSize: 17.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w500,
                                color: onSale?Color(0xffc3b1e1):null,
                              ),
                            ),
                          ),
                          if (('' != regularPrice) &&
                              onSale)
                            Flexible(
                              child: AutoSizeText(
                                formatPrice(regularPrice, context),
                                textAlign: TextAlign.start,
                                maxLines: 1,
                                minFontSize: 10.0,
                                style: AppTextStyles
                                    .bodyMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  color: AppColors
                                      .black30,
                                  fontSize: 14.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w500,
                                  decoration:
                                  TextDecoration.lineThrough,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.all(8.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  Builder(
                    builder: (context) {
                      if (onSale) {
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(30.0),
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                8.0, 4.0, 8.0, 4.0),
                            child: Text("home_sale_badge".tr(),
                              textAlign: TextAlign.center,
                              style: AppTextStyles
                                  .bodyMedium().copyWith(
                                fontFamily: 'SF Pro Display',
                                color: AppColors
                                    .primaryBackground,
                                fontSize: 12.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.normal,
                                height: 1.0,
                              ),
                            ),
                          ),
                        );
                      } else {
                        return Container(
                          decoration: BoxDecoration(),
                        );
                      }
                    },
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      if(!SessionManager().isLoggedIn){
                        AppToast.show(message:"login_required_to_fav".tr(),isError: true);
                        return;
                      }
                      final cubit = HomeCubit.get(context);
                       cubit.toggleFavourite(product!,context);
                    },
                    child: Container(
                      width: 24.0,
                      height: 24.0,
                      decoration: BoxDecoration(
                        color: AppColors.secondaryBackground,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 2.0,
                            color:
                            AppColors.shadowColor,
                            offset: Offset(
                              0.0,
                              1.0,
                            ),
                            spreadRadius: 0.0,
                          )
                        ],
                        shape: BoxShape.circle,
                      ),
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Builder(
                        builder: (context) {
                          if (product!=null&&HomeCubit.get(context).isFavourite(product!.id)) {
                            return Icon(
                              Icons.favorite_rounded,
                              color: AppColors.primary,
                              size: 16.0,
                            );
                          } else {
                            return Icon(
                              Icons.favorite_border_rounded,
                              color: Colors.black,
                              size: 16.0,
                            );
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildSafeProductImage() {
    final isValid = image.isNotEmpty &&
        Uri.tryParse(image)?.hasScheme == true &&
        Uri.tryParse(image)?.hasAuthority == true;

    if (!isValid) {
      return Image.asset(
        'assets/images/error_image.png',
        fit: BoxFit.contain,
        width: double.infinity,
        height: double.infinity,
      );
    }

    return CachedNetworkImage(
      imageUrl: image,
      fit: BoxFit.contain,
      width: double.infinity,
      height: double.infinity,
      fadeInDuration: const Duration(milliseconds: 200),
      fadeOutDuration: const Duration(milliseconds: 200),
      placeholder: (_, __) => const Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
      errorWidget: (_, __, ___) => Image.asset(
        'assets/images/error_image.png',
        fit: BoxFit.contain,
      ),
    );
  }

}

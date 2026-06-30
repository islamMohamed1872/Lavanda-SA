import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/controllers/product/product_states.dart';
import 'package:lavanda/views/product/widgets/expanded_image_view.dart';
import 'package:page_transition/page_transition.dart';

import '../../../models/product_model.dart';

class ProductImageWidget extends StatelessWidget {
  final List<ProductImage> images;
  final bool? onSale;
  const ProductImageWidget({super.key, required this.images, this.onSale});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit,ProductStates>(
      builder: (context,state) {
        final cubit = ProductCubit.get(context);
        final List<ProductImage> imagesList = images;
        if (images.isNotEmpty) {
          return Container(
            width: double.infinity,
            height: 423.0,
            decoration: BoxDecoration(
              color: AppColors.secondaryBackground,
            ),
            child: Stack(
              children: [
                PageView.builder(
                  controller:
                      PageController(
                          initialPage:
                          max(0, min(0, imagesList.length - 1))),
                  onPageChanged: (index) async {
                    cubit.changePageViewIndex(index);
                  },
                  scrollDirection: Axis.horizontal,
                  itemCount: imagesList.length,
                  itemBuilder: (context, imagesListIndex) {
                    final imagesListItem = imagesList[imagesListIndex];
                    return InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        await Navigator.push(
                          context,
                          PageTransition(
                            type: PageTransitionType.fade,
                            child: ExpandedImageView(
                              image: CachedNetworkImage(
                                fadeInDuration:
                                Duration(milliseconds: 200),
                                fadeOutDuration:
                                Duration(milliseconds: 200),
                                imageUrl: imagesListItem.src,
                                fit: BoxFit.contain,
                                alignment: Alignment(0.0, 0.0),
                                errorWidget:
                                    (context, error, stackTrace) =>
                                    Image.asset(
                                      'assets/images/error_image.png',
                                      fit: BoxFit.contain,
                                      alignment: Alignment(0.0, 0.0),
                                    ),
                              ),
                              allowRotation: false,
                              useHeroAnimation: false,
                            ),
                          ),
                        );
                      },
                      child: CachedNetworkImage(
                        fadeInDuration: Duration(milliseconds: 200),
                        fadeOutDuration: Duration(milliseconds: 200),
                        imageUrl: imagesListItem.src,
                        fit: BoxFit.contain,
                        alignment: Alignment(0.0, 0.0),
                        errorWidget: (context, error, stackTrace) =>
                            Image.asset(
                              'assets/images/error_image.png',
                              fit: BoxFit.contain,
                              alignment: Alignment(0.0, 0.0),
                            ),
                      ),
                    );
                  },
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    child: Padding(
                      padding:
                      EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 20.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.lightGray,
                              borderRadius: BorderRadius.circular(24.0),
                            ),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  20.0, 6.0, 20.0, 6.0),
                              child: RichText(
                                textScaler: MediaQuery.of(context).textScaler,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: (cubit.pageViewIndex+1).toString(),
                                      style: AppTextStyles
                                          .bodyMedium().copyWith(
                                        fontFamily: 'SF Pro Display',
                                        color: AppColors
                                            .primary,
                                        fontSize: 16.0,
                                        letterSpacing: 0.16,
                                      ),
                                    ),
                                    TextSpan(
                                      text: "/",
                                      style: TextStyle(
                                        fontFamily: 'SF Pro Display',
                                        color: AppColors
                                            .primaryText,
                                        fontSize: 14.0,
                                      ),
                                    ),
                                    TextSpan(
                                      text: images.length.toString(),
                                      style: TextStyle(
                                        fontFamily: 'SF Pro Display',
                                        color: AppColors
                                            .primaryText,
                                        fontSize: 14.0,
                                      ),
                                    )
                                  ],
                                  style: AppTextStyles
                                      .bodyMedium().copyWith(
                                    fontFamily: 'SF Pro Display',
                                    fontSize: 16.0,
                                    letterSpacing: 0.16,
                                  ),
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                          if (onSale ?? true)
                            Container(
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 2.0, 8.0, 2.0),
                                child: Text("home_sale_badge".tr(),
                                  textAlign: TextAlign.start,
                                  style: AppTextStyles
                                      .bodyMedium().copyWith(
                                    fontFamily: 'SF Pro Display',
                                    color: AppColors
                                        .primaryBackground,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    height: 1.5,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        } else {
          return Container(
            decoration: BoxDecoration(),
          );
        }
      },
    );
  }

}

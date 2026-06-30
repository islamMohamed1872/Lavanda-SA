import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_textstyles.dart';
import '../widgets/product_widget.dart';

class PopularProductComponent extends StatelessWidget {
  final HomeCubit cubit;
  const PopularProductComponent({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 12,vertical: 10),
      color: AppColors.secondary,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            /// popular products header
            Column(
              mainAxisSize: MainAxisSize.max,
              spacing: 16,
              children: [
                Text(
                  "popular_products_with_emoji".tr(),
                  textAlign: TextAlign.start,
                  style: AppTextStyles.bodyMedium().copyWith(
                    fontFamily: 'SF Pro Display',
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    height: 1.5,
                  ),
                ),
                InkWell(
                  splashColor: Colors
                      .transparent,
                  focusColor: Colors
                      .transparent,
                  hoverColor: Colors
                      .transparent,
                  highlightColor:
                  Colors
                      .transparent,
                  onTap: ()  {
                    cubit.setActiveList(cubit.popularProducts,ProductSource.popular);

                    context.push("/home-expanded-products",
                    extra: {
                      'title': "popular_products".tr(),
                    }
                    );
                  },
                  child: Container(
                    // width: 100.0,
                    height: 36.0,
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 20),
                    decoration:
                    BoxDecoration(
                      color: AppColors
                          .primary,
                      borderRadius:
                      BorderRadius
                          .circular(
                          4.0),
                    ),
                    alignment:
                    AlignmentDirectional(
                        0.0,
                        0.0),
                    child: Text("home_view_all".tr(),
                      textAlign:
                      TextAlign
                          .center,
                      maxLines: 1,
                      style: AppTextStyles
                          .bodyMedium().copyWith(
                        fontFamily:
                        'SF Pro Display',
                        color: Colors
                            .white,
                        fontSize:
                        17.0,
                        letterSpacing:
                        0.0,
                        fontWeight:
                        FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 12),
            /// sale products
            Skeletonizer(
              enabled: cubit.popularProducts.isEmpty,

              child: Row(
                children: List.generate(5, (index) {
                  final loading = cubit.popularProducts.isEmpty;
                  final item = (!loading && index < cubit.popularProducts.length)
                      ? cubit.popularProducts[index]
                      : null;

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ProductWidget(
                      product: item,
                      height: 300,
                      width: 200,
                      showImage: true,
                      image: item?.images.isNotEmpty == true ? item!.images[0].src : "",
                      review: item?.ratingCount?.toString() ?? "0",
                      onSale: item?.onSale ?? false,
                      regularPrice: item?.regularPrice ?? "",
                      price: item?.price ?? "0",
                      name: item?.name ?? "Loading product name",
                      isInFavourite: false,
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

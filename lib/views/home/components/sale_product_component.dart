import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_textstyles.dart';
import '../widgets/product_widget.dart';

class SaleProductComponent extends StatelessWidget {
  final HomeCubit cubit;
  const SaleProductComponent({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 12,vertical: 10),
      color: AppColors.secondary,
      child: Column(
        children: [
          /// sale products header
          Row(
            mainAxisSize: MainAxisSize.max,
            spacing: 5,
            children: [
              Text(
                "sale_product".tr(),
                textAlign: TextAlign.start,
                maxLines: 1,
                style: AppTextStyles.bodyMedium().copyWith(
                  fontFamily: 'SF Pro Display',
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  height: 1.5,
                ),
              ),
              Image.asset(
                'assets/images/smile.png',
                width: 27.0,
                height: 27.0,
                fit: BoxFit.cover,
              ),
              const Spacer(),
              InkWell(
                onTap: () {
                  cubit.setActiveList(cubit.saleProducts,ProductSource.sale);

                  context.push("/home-expanded-products",
                  extra: {
                    'title': "sale_product".tr(),
                  }
                  );
                },
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    10.0,
                    0.0,
                    10.0,
                    0.0,
                  ),
                  child: Text(
                    "home_view_all".tr(),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodyMedium().copyWith(
                      fontFamily: 'SF Pro Display',
                      fontSize: 14.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                      height: 1.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          /// sale products
          Skeletonizer(
            enabled: cubit.saleProducts.isEmpty,
            effect: ShimmerEffect(
              baseColor: AppColors.black20,
              highlightColor: AppColors.black10,
              duration: const Duration(milliseconds: 1200),
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 0,
                mainAxisSpacing: 12,
                childAspectRatio: 180.h / 300.h,
              ),
              itemCount: 4,
              itemBuilder: (context, index) {
                final loading = cubit.saleProducts.isEmpty;
                final item = loading ? null : cubit.saleProducts[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: ProductWidget(
                    product: item,
                    width: null,
                    height: 300,
                    showImage: true,
                    image: loading ? "" : (item!.images.isNotEmpty ? item.images[0].src : ""),
                    review: loading ? "0" : item!.ratingCount.toString(),
                    onSale: loading ? false : item!.onSale,
                    regularPrice: loading ? "" : item!.regularPrice,
                    price: loading ? "0" : item!.price,
                    name: loading ? "Loading product name" : item!.name,
                    isInFavourite: false,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

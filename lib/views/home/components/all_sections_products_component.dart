import 'package:flutter/material.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../constants/app_colors.dart';
import '../widgets/product_widget.dart';

class AllSectionsProductsComponent extends StatelessWidget {
  final HomeCubit cubit;
  const AllSectionsProductsComponent({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: cubit.allSectionsProducts.isEmpty,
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
            cubit.allSectionsProducts.isEmpty ? 6 : cubit.allSectionsProducts.length,
                (index) {
              final loading = cubit.allSectionsProducts.isEmpty;
              final item = loading ? null : cubit.allSectionsProducts[index];

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: GestureDetector(
                  onTap: () {

                  },
                  child: ProductWidget(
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
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

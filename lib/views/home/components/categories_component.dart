import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../constants/app_colors.dart';
import '../widgets/home_category_item.dart';

class CategoriesComponent extends StatelessWidget {
  final cubit;
  const CategoriesComponent({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: cubit.categories.isEmpty,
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
            cubit.categories.isEmpty ? 6 : cubit.categories.length,
                (index) {
              final item =
              cubit.categories.isEmpty ? null : cubit.categories[index];

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: item == null
                /// Skeleton item
                    ? Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.black20,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      width: 50,
                      height: 10,
                      color: AppColors.black20,
                    ),
                  ],
                )

                /// Real item
                    : HomeCategoryItem(
                  width: 80.w,
                  image: item.imageUrl ?? "",
                  name: item.name,
                  id: item.id,
                  index: index,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

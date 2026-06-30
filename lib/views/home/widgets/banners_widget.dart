import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../constants/app_colors.dart';

class BannersWidget extends StatelessWidget {
  final HomeCubit cubit;
  const BannersWidget({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190,
      child: Column(
        children: [
        SizedBox(
        width: double.infinity,
        child: AspectRatio(
          aspectRatio: 2.5/1,
          child: Skeletonizer(
            enabled: cubit.banners.isEmpty,
            effect: ShimmerEffect(
              baseColor: AppColors.black20,
              highlightColor: AppColors.black10,
            ),
            child: CarouselSlider.builder(
              itemCount: cubit.banners.isEmpty ? 3 : cubit.banners.length,
              carouselController: cubit.carouselController,
              itemBuilder: (context, index, realIndex) {
                final banner =
                cubit.banners.isEmpty ? null : cubit.banners[index];

                return ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: banner == null
                      ? Container(color: AppColors.black20)
                      : CachedNetworkImage(
                    imageUrl: banner.image,
                    fit: BoxFit.fill,
                  ),
                );
              },
              options: CarouselOptions(
                viewportFraction: 0.88,
                enlargeCenterPage: true,
                autoPlay: true,
              ),
            ),
          ),
        ),
      ),
          const SizedBox(height: 10),
          /// DOTS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              cubit.banners.isEmpty?4: cubit.banners.length,
                  (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 9 ,
                height:  9 ,
                decoration: BoxDecoration(
                  color: cubit.currentBannerIndex == index
                      ? AppColors.primary
                      : AppColors.black10,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

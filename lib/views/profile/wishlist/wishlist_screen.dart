import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/profile/widgets/no_favourite_component.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../home/widgets/product_widget.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit,ProfileStates>(
      builder: (context,state) {
        final cubit = ProfileCubit.get(context);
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
                  CustomAppBar(isBack: true,title: "wishlist".tr(),),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          6.0, 0.0, 6.0, 0.0),
                      child: Builder(
                        builder: (context) {
                          final wishList = cubit.favouriteProducts;
                          if (wishList.isEmpty) {
                            return NoFavouriteComponent();
                          }
                          return GridView.builder(
                            padding: EdgeInsets.fromLTRB(
                              0,
                              6.0,
                              0,
                              6.0,
                            ),
                            gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: () {
                                if (MediaQuery.sizeOf(context).width < 810.0) {
                                  return 2;
                                } else if ((MediaQuery.sizeOf(context).width >= 810.0) &&
                                    (MediaQuery.sizeOf(context).width < 1280.0)) {
                                  return 4;
                                } else if (MediaQuery.sizeOf(context).width >= 1280.0) {
                                  return 6;
                                } else {
                                  return 8;
                                }
                              }(),
                              childAspectRatio: 0.7,
                            ),
                            primary: false,
                            scrollDirection: Axis.vertical,
                            itemCount: wishList.length,
                            itemBuilder: (context, wishListIndex) {
                              final item =
                              wishList[wishListIndex];
                              final loading = wishList.isEmpty;
                              return Padding(
                                padding: EdgeInsets.all(6.0),
                                child: Skeletonizer(
                                  enabled: wishList.isEmpty,
                                  effect: ShimmerEffect(
                                    baseColor: AppColors.black20,
                                    highlightColor: AppColors.black10,
                                    duration: const Duration(milliseconds: 1200),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 5),
                                    child: ProductWidget(
                                      product: item,
                                      width: null,
                                      height: 300,
                                      showImage: true,
                                      image: loading ? "" : (item.images.isNotEmpty ? item.images[0].src : ""),
                                      review: loading ? "0" : item.ratingCount.toString(),
                                      onSale: loading ? false : item.onSale,
                                      regularPrice: loading ? "" : item.regularPrice,
                                      price: loading ? "0" : item.price,
                                      name: loading ? "Loading product name" : item.name,
                                      isInFavourite: false,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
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
    );
  }
}

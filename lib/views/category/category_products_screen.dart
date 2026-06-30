import 'package:cached_network_image/cached_network_image.dart';
import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/widgets/no_product_component.dart';
import 'package:lavanda/widgets/search_and_filter_app_bar.dart';

import '../../controllers/category/category_cubit.dart';
import '../../controllers/category/category_states.dart';
import '../home/widgets/product_widget.dart';

class CategoryProductsScreen extends StatelessWidget {
  final String title;
  int selectedSubCategoryId = 0;

  CategoryProductsScreen({super.key, required this.title});

  Widget build(BuildContext context) {
    final cubit = CategoryCubit.get(context);

    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: BlocBuilder<CategoryCubit, CategoryStates>(
          builder: (context, state) {
            return Column(
              children: [
                SearchAndFilterAppBar(
                  cubit: cubit,
                    backAction: () {
                      context.pop();
                    },
                    filterAction: () => showSortBottomSheet(context),
                    title: title),
                ConditionalBuilder(
                  condition:state is !GetCategoryProductsLoadingState ,
                  builder: (context) {
                    return Expanded(
                      child: Row(
                        children: [
                          if(cubit.subCategories.isNotEmpty)
                          _SubCategorySidebar(),
                          Expanded(child: _ProductsGrid(state)),
                        ],
                      ),
                    );
                  },
                  fallback: (context) => Center(child: CircularProgressIndicator(
                    color: AppColors.primary,
                  )),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("sort_by".tr(), style: AppTextStyles.titleLarge()),
              _sortItem(context, "sort_newest".tr(), SortType.newest),
              _divider(),
              _sortItem(context, "sort_popularity".tr(), SortType.popularity),
              _divider(),
              _sortItem(context, "sort_rating".tr(), SortType.rating),
              _divider(),
              _sortItem(context, "sort_low_price".tr(), SortType.priceLow),
              _divider(),
              _sortItem(context, "sort_high_price".tr(), SortType.priceHigh),
            ],
          ),
        );
      },
    );
  }

  Widget _sortItem(BuildContext context, String title, SortType type) {
    final cubit = CategoryCubit.get(context);

    return ListTile(
      title: Text(title, style: AppTextStyles.bodyLarge()),
      onTap: () {
        cubit.sortProducts(type);
        Navigator.pop(context);
      },
    );
  }

  Widget _divider() => const Divider(height: 1);

}

class _SubCategorySidebar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = CategoryCubit.get(context);

    return Container(
      width: 75.w,
      color: Colors.white,
      margin: EdgeInsetsDirectional.only(top: 10),
      child: ListView(
        padding: const EdgeInsets.only(bottom: 12),
        children: [
          const SizedBox(height: 12),

          /// ALL BUTTON
          _SidebarItem(
            title: "all".tr(),
            image: cubit.categories[cubit.selectedCategoryIndex!].imageUrl,
            isSelected: cubit.selectedCategoryId == cubit.parentCategoryId,
            onTap: () => cubit.showAllProducts(),
          ),

          ...cubit.subCategories.map((cat) {
            return _SidebarItem(
              title: cat.name,
              image: cat.image,
              isSelected: cubit.selectedCategoryId == cat.id,
              onTap: () => cubit.selectSubCategory(cat.id),
            );
          }),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  final String title;
  final String? image;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.title,
    required this.image,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(6),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.grey.shade200,
                child: ClipOval(
                  child: _buildImage(image),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                textAlign: TextAlign.center,
                maxLines: 2,
                style: AppTextStyles.bodyMedium().copyWith(
                  fontFamily:
                  'SF Pro Display',
                  color: isSelected
                      ? Colors
                      .white
                      : AppColors
                      .primaryText,
                  fontSize:
                  13.0,
                  letterSpacing:
                  0.0,
                  fontWeight:
                  FontWeight
                      .normal,
                  height:
                  1.5,
                )
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildImage(String? url) {
    final isValid = url != null &&
        url.isNotEmpty &&
        Uri.tryParse(url)?.hasAbsolutePath == true &&
        Uri.tryParse(url)?.hasScheme == true;

    if (!isValid) {
      return Image.asset(
        "assets/images/error_image.png",
        width: 48,
        height: 48,
        fit: BoxFit.cover,
      );
    }

    return CachedNetworkImage(
      imageUrl: url,
      width: 48,
      height: 48,
      fit: BoxFit.cover,
      placeholder: (context, _) => Center(
        child: SizedBox(
          width: 16,
          height: 16,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
      errorWidget: (_, __, ___) => Image.asset(
        "assets/images/error_image.png",
        fit: BoxFit.cover,
      ),
    );
  }

}

class _ProductsGrid extends StatelessWidget {
  final CategoryStates state;
  const _ProductsGrid(this.state);

  @override
  Widget build(BuildContext context) {
    final cubit = CategoryCubit.get(context);

    if (state is GetCategoryProductsEmptyState) {
      return  Center(child:NoProductComponent());
    }
    if(state is GetCategoryProductsLoadingState)
      {
        return Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        );
      }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.68,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: cubit.categoryProducts.length,
      itemBuilder: (context, index) {
        final products = cubit.categoryProducts;
        if (products.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        final product = products[index];
        final productImage = (product.images.isNotEmpty &&
            product.images.first.src.isNotEmpty)
            ? product.images.first.src
            : null;

        return ProductWidget(
          product: product,
            width: null,
            height: 300.h,
            showImage: productImage != null,
            image: productImage ?? "",
            review: product.ratingCount.toString(),
            onSale: product.onSale,
            regularPrice: product.regularPrice,
            price: product.price,
            name: product.name,
            isInFavourite: false);
      },
    );
  }

}


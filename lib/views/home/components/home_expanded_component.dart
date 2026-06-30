import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/home/home_states.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_textstyles.dart';
import '../../../widgets/search_and_filter_app_bar.dart';
import '../widgets/product_widget.dart';

class HomeExpandedComponent extends StatefulWidget {
  final String title;
  const HomeExpandedComponent({super.key, required this.title,});

  @override
  State<HomeExpandedComponent> createState() => _HomeExpandedComponentState();
}

class _HomeExpandedComponentState extends State<HomeExpandedComponent> {
  final ScrollController _scrollController = ScrollController();
  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 200) {
        HomeCubit.get(context).loadMoreProducts();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: SafeArea(
        child: BlocBuilder<HomeCubit,HomeStates>(
          builder: (context,state) {
            final cubit = HomeCubit.get(context);
            print(state);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SearchAndFilterAppBar(
                  cubit: cubit ,
                    backAction: () {
                      context.pop();
                    },
                    filterAction: () => showSortBottomSheet(context),
                    title: widget.title),
               const SizedBox(
                  height: 15,
                ),
                Expanded(
                  child: Skeletonizer(
                    enabled: cubit.filteredList.isEmpty,
                    effect: ShimmerEffect(
                      baseColor: AppColors.black20,
                      highlightColor: AppColors.black10,
                      duration: const Duration(milliseconds: 1200),
                    ),
                    child: GridView.builder(
                      controller: _scrollController,
                      padding: EdgeInsetsDirectional.symmetric(horizontal: 10),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 0,
                        mainAxisSpacing: 12,
                        childAspectRatio: 180.h / 260.h,
                      ),
                      itemCount: cubit.filteredList.length,
                      itemBuilder: (context, index) {
                        final loading = cubit.filteredList.isEmpty;
                        final item = loading ? null : cubit.filteredList[index];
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
                ),
                if (cubit.isLoadingMore)
                  SizedBox(
                    height: 300,
                    width: 200,
                    child: Center(
                      child: SizedBox(
                        width: 28,
                        height: 28,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.5,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
              ],
            );
          }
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
    final cubit = HomeCubit.get(context);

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

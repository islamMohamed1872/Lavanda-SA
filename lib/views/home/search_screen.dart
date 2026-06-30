import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/home/home_states.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/views/home/widgets/product_widget.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _lastQuery = '';

  // Sort options
  SortType _selectedSort = SortType.newest;
  final List<SortType> _sortOptions = [
    SortType.newest,
    SortType.priceLow,
    SortType.priceHigh,
    SortType.rating,
    SortType.popularity,
  ];

  String _sortLabel(SortType type) {
    switch (type) {
      case SortType.newest: return 'sort_newest'.tr();
      case SortType.priceLow: return 'sort_price_low'.tr();
      case SortType.priceHigh: return 'sort_price_high'.tr();
      case SortType.rating: return 'sort_rating'.tr();
      case SortType.popularity: return 'sort_popularity'.tr();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    if (value == _lastQuery) return;
    _lastQuery = value;
    Future.delayed(const Duration(milliseconds: 400), () {
      if (_controller.text == value && mounted) {
        HomeCubit.get(context).searchHomeProducts(value);
      }
    });
  }

  void _showSortSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.primaryBackground,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 36,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'sort_by'.tr(),
              style: AppTextStyles.bodyMedium().copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            ..._sortOptions.map((sort) => ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                _sortLabel(sort),
                style: AppTextStyles.bodyMedium().copyWith(fontSize: 15),
              ),
              trailing: _selectedSort == sort
                  ? Icon(Icons.check_rounded, color: AppColors.primary)
                  : null,
              onTap: () {
                setState(() => _selectedSort = sort);
                final cubit = HomeCubit.get(context);
                cubit.searchResults.sort((a, b) {
                  switch (sort) {
                    case SortType.priceLow:
                      return double.parse(a.price.isEmpty ? '0' : a.price)
                          .compareTo(double.parse(b.price.isEmpty ? '0' : b.price));
                    case SortType.priceHigh:
                      return double.parse(b.price.isEmpty ? '0' : b.price)
                          .compareTo(double.parse(a.price.isEmpty ? '0' : a.price));
                    case SortType.rating:
                      return double.parse(b.averageRating.isEmpty ? '0' : b.averageRating)
                          .compareTo(double.parse(a.averageRating.isEmpty ? '0' : a.averageRating));
                    case SortType.popularity:
                      return b.totalSales.compareTo(a.totalSales);
                    default:
                      return b.id.compareTo(a.id);
                  }
                });
                cubit.emit(HomeSearchSuccessState());
                Navigator.pop(context);
              },
            )),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        child: Column(
          children: [

            // ── Search bar ───────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      HomeCubit.get(context).clearSearch();
                      context.pop();
                    },
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppColors.black10,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_rounded,
                        size: 16,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.black10,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: TextField(
                        controller: _controller,
                        autofocus: true,
                        onChanged: _onChanged,
                        style: AppTextStyles.bodyMedium().copyWith(fontSize: 15),
                        decoration: InputDecoration(
                          hintText: 'search_products'.tr(),
                          hintStyle: AppTextStyles.bodyMedium().copyWith(
                            color: AppColors.black30,
                            fontSize: 15,
                          ),
                          prefixIcon: Icon(
                            Icons.search_rounded,
                            size: 20,
                            color: AppColors.black30,
                          ),
                          suffixIcon: ValueListenableBuilder<TextEditingValue>(
                            valueListenable: _controller,
                            builder: (_, value, __) => value.text.isNotEmpty
                                ? IconButton(
                              icon: Icon(
                                Icons.close_rounded,
                                size: 18,
                                color: AppColors.black30,
                              ),
                              onPressed: () {
                                _controller.clear();
                                HomeCubit.get(context).clearSearch();
                              },
                            )
                                : const SizedBox.shrink(),
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // ── Body ─────────────────────────────────────────────
            Expanded(
              child: BlocBuilder<HomeCubit, HomeStates>(
                builder: (context, state) {
                  final cubit = HomeCubit.get(context);

                  // Initial empty state
                  if (!cubit.isSearching) {
                    return _EmptyState(
                      icon: Icons.search_rounded,
                      message: 'search_hint'.tr(),
                    );
                  }

                  // Loading
                  if (cubit.isSearchLoading) {
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  }

                  // No results
                  if (cubit.searchResults.isEmpty) {
                    return _EmptyState(
                      icon: Icons.search_off_rounded,
                      message: 'no_results'.tr(),
                    );
                  }

                  // Results
                  return Column(
                    children: [
                      // ── Results count + sort ──────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${'results_count'.tr()} ${cubit.searchResults.length}',
                              style: AppTextStyles.bodyMedium().copyWith(
                                fontSize: 13,
                                color: AppColors.black30,
                              ),
                            ),
                            GestureDetector(
                              onTap: _showSortSheet,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.black10,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.sort_rounded,
                                        size: 16, color: AppColors.black40),
                                    const SizedBox(width: 5),
                                    Text(
                                      _sortLabel(_selectedSort),
                                      style: AppTextStyles.bodyMedium().copyWith(
                                        fontSize: 13,
                                        color: AppColors.black40,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // ── Grid ─────────────────────────────────
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
                          gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.62,
                          ),
                          itemCount: cubit.searchResults.length,
                          itemBuilder: (context, index) {
                            final product = cubit.searchResults[index];
                            return ProductWidget(
                              product: product,
                              width: double.infinity,
                              height: double.infinity,
                              showImage: true,
                              image: product.images.isNotEmpty
                                  ? product.images[0].src
                                  : '',
                              review: product.ratingCount.toString(),
                              onSale: product.onSale,
                              regularPrice: product.regularPrice,
                              price: product.price,
                              name: product.name,
                              isInFavourite: cubit.isFavourite(product.id),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;

  const _EmptyState({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.black10,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 36, color: AppColors.black30),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: AppTextStyles.bodyMedium().copyWith(
              color: AppColors.black30,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}
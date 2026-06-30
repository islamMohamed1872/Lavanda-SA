import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/home/home_states.dart';
import 'package:lavanda/views/home/components/all_sections_products_component.dart';
import 'package:lavanda/views/home/components/categories_component.dart';
import 'package:lavanda/views/home/components/latest_products_component.dart';
import 'package:lavanda/views/home/components/popular_product_component.dart';
import 'package:lavanda/views/home/components/sale_product_component.dart';
import 'package:lavanda/views/home/components/trending_products_component.dart';
import 'package:lavanda/views/home/widgets/banners_widget.dart';
import 'package:lavanda/views/home/widgets/home_category_item.dart';
import 'package:lavanda/views/home/widgets/home_header.dart';
import 'package:lavanda/views/home/widgets/product_widget.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../controllers/category/category_cubit.dart';
import '../../widgets/app_divider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final cubit = HomeCubit.get(context);
        return SingleChildScrollView(
          child: Column(
            children: [
              /// header
              HomeHeader(),
              const SizedBox(height: 15),
              /// banners
              BannersWidget(cubit: cubit),
              const SizedBox(height: 5),
              AppDivider(),
              /// categories header
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  12.0,
                  15.0,
                  12.0,
                  30.0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "home_categories_title".tr(),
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
                    InkWell(
                      onTap: () async {
                        cubit.changeNavBarIndex(1);
                        CategoryCubit.get(context).getCategories(context);
                      },
                      child: Container(
                        height: 29.0,
                        decoration: BoxDecoration(
                          color: AppColors.black10,
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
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
                    ),
                  ],
                ),
              ),
              /// categories
              CategoriesComponent(cubit: cubit),
              const SizedBox(height: 15),
              AppDivider(),
              /// Trending header
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  12.0,
                  15.0,
                  12.0,
                  20.0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "home_trending_products_title".tr(),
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
                    InkWell(
                      onTap: () {
                        cubit.setActiveList(cubit.trendingProducts,ProductSource.trending);
                        context.push(
                          '/home-expanded-products',
                          extra: {
                            'title': "home_trending_products_title".tr(),
                          },
                        );
                      },
                      child: Container(
                        height: 29.0,
                        decoration: BoxDecoration(
                          color: AppColors.black10,
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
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
                    ),
                  ],
                ),
              ),
              /// Trending products
              TrendingProductsComponent(cubit: cubit),
              const SizedBox(height: 15),
              AppDivider(),
              /// sale products
              SaleProductComponent(cubit: cubit),
              AppDivider(),
              /// best seller header
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  12.0,
                  15.0,
                  12.0,
                  15.0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "best_seller".tr(),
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
                    InkWell(
                      onTap: ()  {
                        cubit.setActiveList(cubit.allSectionsProducts,ProductSource.allSections);

                        context.push(
                          '/home-expanded-products',
                          extra: {
                            'title': "best_seller".tr(),
                          },
                        );
                      },
                      child: Container(
                        height: 29.0,
                        decoration: BoxDecoration(
                          color: AppColors.black10,
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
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
                    ),
                  ],
                ),
              ),
              AllSectionsProductsComponent(cubit: cubit),
              const SizedBox(height: 15),
              AppDivider(),
              /// popular products
              PopularProductComponent(cubit: cubit),
              AppDivider(),
              /// latest products header
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  12.0,
                  15.0,
                  12.0,
                  15.0,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "latest_products".tr(),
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
                    InkWell(
                      onTap: () {
                        cubit.setActiveList(cubit.latestProducts,ProductSource.latest);

                        context.push(
                          '/home-expanded-products',
                          extra: {
                            'title': "latest_products".tr(),
                          },
                        );
                      },
                      child: Container(
                        height: 29.0,
                        decoration: BoxDecoration(
                          color: AppColors.black10,
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        alignment: AlignmentDirectional(0.0, 0.0),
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
                    ),
                  ],
                ),
              ),
              LatestProductsComponent(cubit: cubit),
            ],
          ),
        );
      },
    );
  }
}

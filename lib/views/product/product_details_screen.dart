import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/controllers/product/product_states.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/models/product_model.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/views/product/widgets/add_to_cart_widget.dart';
import 'package:lavanda/views/product/widgets/product_details_widget.dart';
import 'package:lavanda/views/product/widgets/product_image_widget.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Stack(
            alignment: AlignmentGeometry.bottomCenter,
            children: [
              CustomScrollView(
                  slivers: [
                    SliverAppBar(
                      pinned: true,
                      snap: false,
                      floating: false,
                      toolbarHeight: 72,
                      backgroundColor: Colors.white,
                      surfaceTintColor: Colors.white,
                      shadowColor: Colors.black12,
                      expandedHeight: 423,
                      leadingWidth: 64,
                      elevation: 0,
                      leading: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          context.pop();
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12, right: 12),
                          child: Container(
                            height: 40,
                            width: 40,
                            decoration: BoxDecoration(
                              color: AppColors.black10,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Padding(
                              padding: EdgeInsets.all(8.0),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: SvgPicture.asset(
                                  'assets/images/back.svg',
                                  width: 24.0,
                                  height: 24.0,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      actions: [
                        BlocBuilder<ProductCubit,ProductStates>(
                          builder: (context,state) {
                            final cubit = ProductCubit.get(context);
                            return InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                cubit.toggleFavourite(product,context);
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.black10,
                                  shape: BoxShape.circle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child:cubit.isFavourite(product.id)?Icon(
                                    Icons.favorite_rounded,
                                    color: AppColors.primary,
                                    size: 24.0,
                                  ):
                                  Icon(
                                    Icons.favorite_border_rounded,
                                    color: Colors.black,
                                    size: 24.0,
                                  )
                                ),
                              ),
                            );
                          }
                        ),
                        SizedBox(
                          width: 12,
                        ),
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            context.push("/cart",
                            extra: {
                              'isBack': true,
                            }
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(),
                            child: Stack(
                              alignment: AlignmentDirectional(1.3, -2.2),
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: AppColors.black10,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(8.0),
                                    child: Icon(
                                      Icons.shopping_cart_outlined,
                                      color: Colors.black,
                                      size: 24.0,
                                    ),
                                  ),
                                ),
                                if (SessionManager().currentUser!=null)
                                  BlocBuilder<ProductCubit,ProductStates>(
                                    builder: (context,state) {
                                      final cubit = ProductCubit.get(context);
                                      print(cubit.cart.length);
                                      print(state);
                                      return Container(
                                        decoration: BoxDecoration(
                                          color:AppColors.primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Padding(
                                          padding: EdgeInsets.all(5.0),
                                          child: Text(
                                            cubit.cart.length.toString(),
                                            textAlign: TextAlign.start,
                                            maxLines: 1,
                                            style: AppTextStyles
                                                .bodyMedium().copyWith(
                                              fontFamily: 'SF Pro Display',
                                              color: AppColors
                                                  .primaryBackground,
                                              fontSize: 13.0,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.normal,
                                              height: 1.5,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 12,
                        ),
                      ],
                      flexibleSpace: FlexibleSpaceBar(background: ProductImageWidget(images: product.images))),
                    SliverList(
                      delegate: SliverChildListDelegate(
                        [
                          ProductDetailsWidget(product: product),
                        ],
                      ),
                    ),

                  ]
                    ),
              AddToCartWidget(product: product),
            ],
          )
      ),
    );
  }
}

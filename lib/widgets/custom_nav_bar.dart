import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/cart/cart_states.dart';
import 'package:lavanda/controllers/category/category_cubit.dart';
import 'package:lavanda/controllers/home/home_states.dart';
import 'package:lavanda/services/session_manager.dart';

import '../controllers/home/home_cubit.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = HomeCubit.get(context);

    return BlocBuilder<HomeCubit,HomeStates>(
      builder: (context,state) {
        return Container(
          padding: const EdgeInsetsDirectional.only(top: 8,bottom: 25),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(color: Colors.black12, blurRadius: 6),
            ],
          ),
          child: Row(
            children: List.generate(4, (index) {
              return Expanded(
                child: InkWell(
                  onTap: (){
                    cubit.changeNavBarIndex(index);
                    if(index == 1){
                      CategoryCubit.get(context).getCategories(context);
                    }
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildIcon(context, index, cubit.selectedNavBarIndex),
                      const SizedBox(height: 4),
                      Text(
                        _labels[index],
                        style:  AppTextStyles
                            .bodyMedium().copyWith(
                          fontFamily: 'SF Pro Display',
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        );
      }
    );
  }

  Widget _buildIcon(BuildContext context, int index, int current) {
    final isSelected = index == current;

    final iconsFilled = [
      Icons.other_houses_rounded,
      Icons.dashboard_customize_sharp,
      Icons.shopping_cart,
      Icons.person_sharp,
    ];

    final iconsOutlined = [
      Icons.other_houses_outlined,
      Icons.dashboard_customize_outlined,
      Icons.shopping_cart_outlined,
      Icons.person_outline,
    ];

    return Container(
      width: 36,
      height: 36,
      decoration: isSelected
          ? BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.2),
        shape: BoxShape.circle,
      )
          : null,
      alignment: Alignment.center,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Icon(
            isSelected ? iconsFilled[index] : iconsOutlined[index],
            size: 20,
            color: isSelected ? AppColors.primary : AppColors.black40,
          ),

          if (index == 2&&SessionManager().isLoggedIn)
            Positioned(
              right: -15,
              top: -4,
              child: BlocBuilder<CartCubit, CartStates>(
                buildWhen: (prev, curr) => curr is GetCartSuccessState,
                builder: (context, state) {
                  final count = CartCubit.get(context).cart.length;

                  if (count == 0) return SizedBox.shrink();


                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    constraints: BoxConstraints(minWidth: 18),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      count > 99 ? "99+" : count.toString(),
                      style: AppTextStyles.bodySmall().copyWith(
                        color: AppColors.primaryBackground,
                        fontSize: 10,
                        height: 1,
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  static final List _labels = ["home_nav_home".tr(), "home_nav_category".tr(), "home_nav_cart".tr(), "home_nav_profile".tr()];
}

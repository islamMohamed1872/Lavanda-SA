import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/cart/cart_states.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/controllers/product/product_states.dart';

import '../../../constants/app_colors.dart';
import '../../../constants/app_textstyles.dart';
import '../../../services/session_manager.dart';
import '../../../widgets/app_logo.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final user = SessionManager().currentUser;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: AppColors.primaryBackground),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              12.0,
              16.0,
              12.0,
              16.0,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              spacing: 12,
              children: [
                AppLogo(height: 46.0, width: 46.0),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "home_welcome_back".tr(),
                        textAlign: TextAlign.start,
                        style: AppTextStyles.bodyMedium().copyWith(
                          fontFamily: 'SF Pro Display',
                          fontSize: 16.0,
                          letterSpacing: 0.16,
                          fontWeight: FontWeight.normal,
                          height: 1.5,
                        ),
                      ),
                      if (user != null)
                        Text(
                          user.firstName==''||user.lastName==''? user.username:
                          "${user.firstName} ${user.lastName}"
                          ,
                          textAlign: TextAlign.start,
                          style: AppTextStyles.bodyMedium()
                              .copyWith(
                            fontFamily: 'SF Pro Display',
                            fontSize: 18.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            height: 1.5,
                          ),
                        ),
                    ],
                  ),
                ),
                InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    context.push('/search');
                  },
                  child: Container(
                    width: 40.0,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: AppColors.black10,
                      shape: BoxShape.circle,
                    ),
                    alignment: AlignmentDirectional(0.0, 0.0),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(0.0),
                      child: SvgPicture.asset(
                        'assets/images/search.svg',
                        width: 24.0,
                        height: 24.0,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                BlocBuilder<CartCubit,CartStates>(
                  builder: (context,state) {
                    final cubit = CartCubit.get(context);
                    return InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        HomeCubit.get(context).changeNavBarIndex(2);
                      },
                      child: Container(
                        decoration: BoxDecoration(),
                        child: Stack(
                          alignment: AlignmentDirectional(1.3, -2.2),
                          children: [
                            Container(
                              width: 40.0,
                              height: 40.0,
                              decoration: BoxDecoration(
                                color: AppColors.black10,
                                shape: BoxShape.circle,
                              ),
                              alignment: AlignmentDirectional(0.0, 0.0),
                              child: Icon(
                                Icons.shopping_cart_outlined,
                                color: Colors.black,
                                size: 24.0,
                              ),
                            ),
                            if ((user != null&&cubit.cart.isNotEmpty))
                              Container(
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                                alignment: AlignmentDirectional(
                                  0.0,
                                  0.0,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(5.0),
                                  child: Text(
                                    cubit.cart.length.toString(),
                                    textAlign: TextAlign.start,
                                    maxLines: 1,
                                    style: AppTextStyles.bodyMedium()
                                        .copyWith(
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
                              ),
                          ],
                        ),
                      ),
                    );
                  }
                ),
              ],
            ),
          ),
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: AppColors.black10,
          ),
        ],
      ),
    );
  }
}

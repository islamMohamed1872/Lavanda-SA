import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/profile/widgets/profile_item.dart';
import 'package:lavanda/widgets/app_divider.dart';

import '../../constants/app_textstyles.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
              CustomAppBar(isBack: false,title: "home_nav_profile".tr(),),
              AppDivider(),
              ProfileItem(
                icon: 'assets/images/my_profile.svg',
                title: "my_profile".tr(),
                onTap: () => _handleAuthAction(
                  context: context,
                  onAuthenticated: () {
                    context.push("/my-profile");
                  },
                ),
              ),

              ProfileItem(
                icon: 'assets/images/My_address.svg',
                title: "my_address".tr(),
                onTap: () => _handleAuthAction(
                  context: context,
                  onAuthenticated: () {
                    context.push("/my-address");
                  },
                ),
              ),

              ProfileItem(
                icon: 'assets/images/My_orders.svg',
                title: "my_orders".tr(),
                onTap: () => _handleAuthAction(
                  context: context,
                  onAuthenticated: () {
                    ProfileCubit.get(context).initOrdersPaging();
                    context.push("/my-orders");
                    // navigate to orders
                  },
                ),
              ),

              ProfileItem(
                icon: 'assets/images/unLike.svg',
                title: "wishlist".tr(),
                onTap: () => _handleAuthAction(
                  context: context,
                  onAuthenticated: () {
                    ProfileCubit.get(context).loadFavourites();
                    context.push("/wishlist");
                    // navigate to wishlist
                  },
                ),
              ),

              ProfileItem(
                icon: 'assets/images/setting.svg',
                title: "settings".tr(),
                showDivider: false,
                onTap: () {
                  context.push("/settings");
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _handleAuthAction({
    required BuildContext context,
    required VoidCallback onAuthenticated,
  }) {
    if (SessionManager().isLoggedIn) {
      onAuthenticated();
    } else {
      AppToast.show(
        message: "please_login_first".tr(),
      );
    }
  }

}



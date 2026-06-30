import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/views/profile/widgets/my_profile_appbar.dart';
import 'package:lavanda/views/profile/widgets/profile_info_item.dart';

class MyProfileScreen extends StatelessWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = SessionManager().currentUser!;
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
              MyProfileAppbar(isBack: true, title: "my_profile".tr(), isEdit: true),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    0,
                    13.0,
                    0,
                    13.0,
                  ),
                  scrollDirection: Axis.vertical,
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.primaryBackground,
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ProfileInfoItem(
                              icon: 'assets/images/my_profile.svg',
                              label: "name".tr(),
                              value: user.firstName.isNotEmpty && user.lastName.isNotEmpty
                                  ? '${user.firstName} ${user.lastName}'
                                  : user.username,
                              showDivider: true,
                            ),

                            const SizedBox(height: 12),

                            ProfileInfoItem(
                              icon: 'assets/images/mail.svg',
                              label: "email".tr(),
                              value: user.email,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

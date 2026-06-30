import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/profile/widgets/my_profile_appbar.dart';
import 'package:lavanda/views/profile/widgets/profile_info_item.dart';

import '../../../controllers/profile/profile_cubit.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              CustomAppBar(isBack: true, title: "contact_us".tr()),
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
                            InkWell(
                              onTap: () => cubit.openEmail("info@lavanda-sa.com"),
                              child: ProfileInfoItem(
                                icon: 'assets/images/mail.svg',
                                label: "email".tr(),
                                value: "info@lavanda-sa.com",
                                showDivider: true,
                              ),
                            ),

                            const SizedBox(height: 12),

                            InkWell(
                              onTap: () => cubit.openPhone("+118002123434"),
                              child: ProfileInfoItem(
                                icon: 'assets/images/call.svg',
                                label: "phone_number".tr(),
                                value: "+966 56 059 4232",
                              ),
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

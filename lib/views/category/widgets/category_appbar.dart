import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';

import '../../../controllers/category/category_cubit.dart';

class CategoryAppbar extends StatelessWidget {
  final bool isBack;
  const CategoryAppbar({super.key, required this.isBack});

  @override
  Widget build(BuildContext context) {
    final cubit = CategoryCubit.get(context);

    return Container(
      width: double.infinity,
      color: AppColors.primaryBackground,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
      child: Row(
        children: [

          /// 🔙 BACK BUTTON
          if (isBack)
            InkWell(
              onTap: () => context.pop(),
              child: CircleAvatar(
                backgroundColor: AppColors.black10,
                child: SvgPicture.asset('assets/images/back.svg', width: 20),
              ),
            )
          else
            const SizedBox(width: 40),

          const SizedBox(width: 8),

          /// 🔄 TITLE ↔ SEARCH FIELD ANIMATION
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, anim) =>
                  FadeTransition(opacity: anim, child: child),
              child: cubit.isSearching
                  ? TextField(
                key: const ValueKey('search'),
                controller: cubit.searchController,
                autofocus: true,
                onChanged: cubit.searchCategories,
                decoration: InputDecoration(
                  hintText: "Search categories...",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              )
                  : AutoSizeText(
                "home_categories_title".tr(),
                key: const ValueKey('title'),
                textAlign: TextAlign.center,
                maxLines: 1,
                style: AppTextStyles.bodyMedium().copyWith(
                  fontFamily: 'SF Pro Display',
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          const SizedBox(width: 8),

          /// 🔍 / ❌ BUTTON
          InkWell(
            onTap: cubit.toggleSearch,
            child: CircleAvatar(
              backgroundColor: AppColors.black10,
              child: !cubit.isSearching ?
              Container(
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
              ):
              Icon(
                Icons.close,
                color: Colors.black,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

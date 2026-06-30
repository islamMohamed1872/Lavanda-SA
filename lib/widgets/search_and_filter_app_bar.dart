import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';

import '../controllers/category/category_cubit.dart';

class SearchAndFilterAppBar extends StatelessWidget {
  final GestureTapCallback backAction;
  final GestureTapCallback filterAction;
  final String title;
  final cubit;

  SearchAndFilterAppBar({
    super.key,
    required this.backAction,
    required this.filterAction,
    required this.title,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
      color: AppColors.primaryBackground,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
      child: Row(
        children: [

          /// 🔙 BACK
          _circleIcon('assets/images/back.svg', backAction),

          const SizedBox(width: 8),

          /// 🔄 TITLE ↔ SEARCH FIELD
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, anim) =>
                  FadeTransition(opacity: anim, child: child),
              child: cubit.isSearchingProduct
                  ? TextField(
                key: const ValueKey('search_products'),
                controller: cubit.productSearchController,
                autofocus: true,
                onChanged: (value) {
                  cubit.searchProducts(value);
                },
                decoration: InputDecoration(
                  hintText: "Search products...",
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
                title,
                key: const ValueKey('title_products'),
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

          /// 🔍 / ❌
          _circleIcon(
            cubit.isSearchingProduct ? null : 'assets/images/search.svg',
                () {
                  cubit.toggleProductSearch();
                },
            icon: cubit.isSearchingProduct ? Icons.close : null,
          ),


          const SizedBox(width: 8),

          /// ⚙️ FILTER
          if (!cubit.isSearchingProduct)
            _circleIcon('assets/images/filter.svg', filterAction),
        ],
      ),
    );
  }

  Widget _circleIcon(String? asset, VoidCallback onTap, {IconData? icon}) {
    return InkWell(
      onTap: (){
        onTap();
      },
      child: CircleAvatar(
        backgroundColor: AppColors.black10,
        child: icon != null
            ? Icon(icon, color: Colors.black)
            : SvgPicture.asset(asset!, width: 22),
      ),
    );
  }

}

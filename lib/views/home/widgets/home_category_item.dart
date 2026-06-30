import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/category/category_cubit.dart';

import '../../../util/util.dart';

class HomeCategoryItem extends StatelessWidget {
  final double? width;
  final bool? showImage;
  final String image;
  final String name;
  final int id;
  final int index;
  const HomeCategoryItem({super.key, required this.width, this.showImage, required this.image, required this.name, required this.id, required this.index});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        CategoryCubit.get(context).initCategoryScreen(id,index,context);
        context.push(
          '/category-products',
          extra: {
            'id': id,
            'title': name,
          },
        );
        },
      child: Container(
        width: width,
        height: 140.0,
        decoration: BoxDecoration(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (showImage ?? true)
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(2.0, 0.0, 2.0, 6.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: CachedNetworkImage(
                    fadeInDuration: Duration(milliseconds: 200),
                    fadeOutDuration: Duration(milliseconds: 200),
                    imageUrl: image,
                    width: double.infinity,
                    height: 79.0,
                    fit: BoxFit.cover,
                    alignment: Alignment(0.0, 0.0),
                    errorWidget: (context, error, stackTrace) => Image.asset(
                      'assets/images/error_image.png',
                      width: double.infinity,
                      height: 79.0,
                      fit: BoxFit.cover,
                      alignment: Alignment(0.0, 0.0),
                    ),
                  ),
                ),
              ),
            Text(
              removeHtmlEntities(name),
              textAlign: TextAlign.center,
              maxLines: 2,
              style: AppTextStyles.bodyMedium().copyWith(
                fontFamily: 'SF Pro Display',
                fontSize: 17.0,
                letterSpacing: 0.0,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
            if (showImage ?? true) Spacer(),
          ],
        ),
      ),
    );
  }
}

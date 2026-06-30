import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/util/util.dart';
import 'package:lavanda/views/product/widgets/html_convert.dart';

class ReviewComponent extends StatelessWidget {
  final String? image;
  final String name;
  final String createdAt;
  final String description;
  final double rate;
  final bool isDivider;
  const ReviewComponent({super.key,required this.image, required this.name, required this.createdAt, required this.rate, required this.isDivider, required this.description});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.max,
          spacing: 14,
          children: [
            Container(
              width: 48.0,
              height: 48.0,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
              ),
              child: CachedNetworkImage(
                fadeInDuration: Duration(milliseconds: 200),
                fadeOutDuration: Duration(milliseconds: 200),
                imageUrl: image!,
                fit: BoxFit.cover,
                errorWidget: (context, error, stackTrace) => Image.asset(
                  'assets/images/error_image.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 1,
                children: [
                  Text(name,
                    textAlign: TextAlign.start,
                    maxLines: 1,
                    style: AppTextStyles.bodyMedium().copyWith(
                      fontFamily: 'SF Pro Display',
                      fontSize: 17.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                  ),
                  Text(
                    formateReviewDate(createdAt),
                    textAlign: TextAlign.start,
                    maxLines: 1,
                    style: AppTextStyles.bodyMedium().copyWith(
                      fontFamily: 'SF Pro Display',
                      fontSize: 14.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.normal,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            RatingBarIndicator(
              itemBuilder: (context, index) => Icon(
                Icons.star_rounded,
                color: AppColors.warning,
              ),
              direction: Axis.horizontal,
              rating: rate,
              unratedColor: AppColors.black20,
              itemCount: 5,
              itemSize: 14.0,
            ),
          ]
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(
              0.0,
              16.0,
              0.0,
             isDivider ? 20.0 : 0.0,
          ),
          child: HtmlConvert(
            text: description,
          ),
        ),
        if (isDivider)
          Divider(
            height: 1.0,
            thickness: 1.0,
            color: AppColors.black20,
          ),
      ],
    );
  }

}

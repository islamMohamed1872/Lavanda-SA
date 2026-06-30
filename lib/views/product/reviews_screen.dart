import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/models/product_review_model.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/product/widgets/review_component.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class ReviewsScreen extends StatelessWidget {
  final List<ProductReview> reviewsList;
  final String averageRating;
  const ReviewsScreen({super.key, required this.reviewsList, required this.averageRating});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SafeArea(
        top: true,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.lightGray,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(isBack: true,title: "reviews".tr(),),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                      0.0, 12.0, 0.0, 0.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: AppColors.primaryBackground,
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          20.0, 0.0, 20.0, 0.0),
                      child: ListView(
                        padding: EdgeInsets.fromLTRB(
                          0,
                          20.0,
                          0,
                          20.0,
                        ),
                        scrollDirection: Axis.vertical,
                        children: [
                          Padding(
                            padding:
                            EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 16.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              spacing: 20,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                  MainAxisAlignment.center,
                                  children: [
                                    RichText(
                                      textScaler:
                                      MediaQuery.of(context)
                                          .textScaler,
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: averageRating,
                                            style: AppTextStyles
                                                .bodyMedium().copyWith(
                                              fontFamily:
                                              'SF Pro Display',
                                              fontSize: 28.0,
                                              letterSpacing:
                                              0.0,
                                              fontWeight:
                                              FontWeight
                                                  .bold,
                                            ),
                                          ),
                                          TextSpan(
                                            text: " / 5",
                                            style: AppTextStyles
                                                .bodyMedium().copyWith(
                                              fontFamily:
                                              'SF Pro Display',
                                              fontSize: 17.0,
                                              letterSpacing:
                                              0.0,
                                              fontWeight:
                                              FontWeight
                                                  .w500,
                                            ),
                                          )
                                        ],
                                        style: AppTextStyles
                                            .bodyMedium().copyWith(
                                          fontFamily:
                                          'SF Pro Display',
                                          letterSpacing: 0.0,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding:
                                      EdgeInsetsDirectional
                                          .fromSTEB(0.0, 14.0,
                                          0.0, 8.0),
                                      child: RatingBarIndicator(
                                        itemBuilder:
                                            (context, index) =>
                                            Icon(
                                              Icons.star_rounded,
                                              color: AppColors.warning,
                                            ),
                                        direction:
                                        Axis.horizontal,
                                        rating: double.parse(
                                            (averageRating)),
                                        unratedColor:
                                       AppColors
                                            .black20,
                                        itemCount: 5,
                                        itemSize: 18.0,
                                      ),
                                    ),
                                    RichText(
                                      textScaler:
                                      MediaQuery.of(context)
                                          .textScaler,
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: reviewsList
                                                .length
                                                .toString(),
                                            style: AppTextStyles
                                                .bodyMedium().copyWith(
                                              fontFamily:
                                              'SF Pro Display',
                                              color: AppColors
                                                  .black30,
                                              fontSize: 17.0,
                                              letterSpacing:
                                              0.0,
                                              fontWeight:
                                              FontWeight
                                                  .w500,
                                              height: 1.5,
                                            ),
                                          ),
                                          TextSpan(
                                            text: " ${"reviews".tr()}",
                                            style: TextStyle(
                                              fontFamily:
                                              'SF Pro Display',
                                              color: AppColors
                                                  .black30,
                                              fontWeight:
                                              FontWeight.w500,
                                              fontSize: 17.0,
                                              height: 1.5,
                                            ),
                                          )
                                        ],
                                        style: AppTextStyles
                                            .bodyMedium().copyWith(
                                          fontFamily:
                                          'SF Pro Display',
                                          color: AppColors
                                              .black30,
                                          fontSize: 17.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                          FontWeight.w500,
                                          height: 1.5,
                                        ),
                                      ),
                                      textAlign: TextAlign.start,
                                      maxLines: 1,
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: 90.0,
                                  child: VerticalDivider(
                                    width: 1.0,
                                    thickness: 1.0,
                                    color: AppColors
                                        .black10,
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisSize:
                                    MainAxisSize.max,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding:
                                        EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0,
                                            4.0,
                                            0.0,
                                            4.0),
                                        child: Row(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          spacing: 8,
                                          children: [
                                            RatingBarIndicator(
                                              itemBuilder:
                                                  (context,
                                                  index) =>
                                                  Icon(
                                                    Icons
                                                        .star_rounded,
                                                    color: AppColors
                                                        .warning,
                                                  ),
                                              direction:
                                              Axis.horizontal,
                                              rating: 5.0,
                                              unratedColor:
                                              AppColors
                                                  .black20,
                                              itemCount: 5,
                                              itemSize: 14.0,
                                            ),
                                            Expanded(
                                              child:
                                              LinearPercentIndicator(
                                                percent: reviewsList
                                                    .where((e) =>
                                                '5' == e.rating.toString())
                                                    .toList()
                                                    .length /
                                                    reviewsList.length,
                                                lineHeight: 4.0,
                                                animation: true,
                                                animateFromLastPercent:
                                                true,
                                                progressColor:
                                                AppColors.warning,
                                                backgroundColor:
                                                AppColors.black20,
                                                barRadius: Radius
                                                    .circular(
                                                    20.0),
                                                padding:
                                                EdgeInsets
                                                    .zero,
                                              ),
                                            ),
                                            Text(
                                              '${reviewsList.where((e) => '5' == e.rating.toString()).toList().length <= 9 ? '0' : ''}${reviewsList.where((e) => '5' == e.rating.toString()).toList().length.toString()}',
                                              textAlign:
                                              TextAlign.start,
                                              style: AppTextStyles.bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize:
                                                14.0,
                                                letterSpacing:
                                                0.0,
                                                fontWeight:
                                                FontWeight
                                                    .normal,
                                                height:
                                                1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                        EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0,
                                            4.0,
                                            0.0,
                                            4.0),
                                        child: Row(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          spacing: 8,
                                          children: [
                                            RatingBarIndicator(
                                              itemBuilder:
                                                  (context,
                                                  index) =>
                                                  Icon(
                                                    Icons
                                                        .star_rounded,
                                                    color: AppColors.warning,
                                                  ),
                                              direction:
                                              Axis.horizontal,
                                              rating: 4.0,
                                              unratedColor: AppColors.black20,
                                              itemCount: 5,
                                              itemSize: 14.0,
                                            ),
                                            Expanded(
                                              child:
                                              LinearPercentIndicator(
                                                percent: reviewsList
                                                    .where((e) =>
                                                '4' == e.rating.toString())
                                                    .toList()
                                                    .length /
                                                    reviewsList.length,
                                                lineHeight: 4.0,
                                                animation: true,
                                                animateFromLastPercent:
                                                true,
                                                progressColor:
                                                AppColors.warning,
                                                backgroundColor:
                                                AppColors.black20,
                                                barRadius: Radius
                                                    .circular(
                                                    20.0),
                                                padding:
                                                EdgeInsets
                                                    .zero,
                                              ),
                                            ),
                                            Text(
                                              '${reviewsList.where((e) => '4' == e.rating.toString()).toList().length <= 9 ? '0' : ''}${reviewsList.where((e) => '4' == e.rating.toString()).toList().length.toString()}',
                                              textAlign:
                                              TextAlign.start,
                                              style: AppTextStyles
                                                  .bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize:
                                                14.0,
                                                letterSpacing:
                                                0.0,
                                                fontWeight:
                                                FontWeight
                                                    .normal,
                                                height:
                                                1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                        EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0,
                                            4.0,
                                            0.0,
                                            4.0),
                                        child: Row(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          spacing: 8,
                                          children: [
                                            RatingBarIndicator(
                                              itemBuilder:
                                                  (context,
                                                  index) =>
                                                  Icon(
                                                    Icons
                                                        .star_rounded,
                                                    color: AppColors.warning,
                                                  ),
                                              direction:
                                              Axis.horizontal,
                                              rating: 3.0,
                                              unratedColor:
                                              AppColors.black20,
                                              itemCount: 5,
                                              itemSize: 14.0,
                                            ),
                                            Expanded(
                                              child:
                                              LinearPercentIndicator(
                                                percent: reviewsList
                                                    .where((e) =>
                                                '3' ==
                                                    e.rating.toString())
                                                    .toList()
                                                    .length /
                                                    reviewsList.length,
                                                lineHeight: 4.0,
                                                animation: true,
                                                animateFromLastPercent:
                                                true,
                                                progressColor:
                                                AppColors.warning,
                                                backgroundColor:
                                                AppColors.black20,
                                                barRadius: Radius
                                                    .circular(
                                                    20.0),
                                                padding:
                                                EdgeInsets
                                                    .zero,
                                              ),
                                            ),
                                            Text(
                                              '${reviewsList.where((e) => '3' == e.rating.toString()).toList().length <= 9 ? '0' : ''}${reviewsList.where((e) => '3' == e.rating.toString()).toList().length.toString()}',
                                              textAlign:
                                              TextAlign.start,
                                              style: AppTextStyles
                                                  .bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize:
                                                14.0,
                                                letterSpacing:
                                                0.0,
                                                fontWeight:
                                                FontWeight
                                                    .normal,
                                                height:
                                                1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                        EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0,
                                            4.0,
                                            0.0,
                                            4.0),
                                        child: Row(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          spacing: 8,
                                          children: [
                                            RatingBarIndicator(
                                              itemBuilder:
                                                  (context,
                                                  index) =>
                                                  Icon(
                                                    Icons
                                                        .star_rounded,
                                                    color: AppColors.warning,
                                                  ),
                                              direction:
                                              Axis.horizontal,
                                              rating: 2.0,
                                              unratedColor:
                                              AppColors.black20,
                                              itemCount: 5,
                                              itemSize: 14.0,
                                            ),
                                            Expanded(
                                              child:
                                              LinearPercentIndicator(
                                                percent: reviewsList
                                                    .where((e) =>
                                                '2' ==
                                                    e.rating.toString())
                                                    .toList()
                                                    .length /
                                                    reviewsList.length,
                                                lineHeight: 4.0,
                                                animation: true,
                                                animateFromLastPercent:
                                                true,
                                                progressColor:
                                                AppColors.warning,
                                                backgroundColor:
                                                AppColors.black20,
                                                barRadius: Radius
                                                    .circular(
                                                    20.0),
                                                padding:
                                                EdgeInsets
                                                    .zero,
                                              ),
                                            ),
                                            Text(
                                              '${reviewsList.where((e) => '2' == e.rating.toString()).toList().length <= 9 ? '0' : ''}${reviewsList.where((e) => '2' == e.rating.toString()).toList().length.toString()}',
                                              textAlign:
                                              TextAlign.start,
                                              style: AppTextStyles
                                                  .bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize:
                                                14.0,
                                                letterSpacing:
                                                0.0,
                                                fontWeight:
                                                FontWeight
                                                    .normal,
                                                height:
                                                1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding:
                                        EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0,
                                            4.0,
                                            0.0,
                                            4.0),
                                        child: Row(
                                          mainAxisSize:
                                          MainAxisSize.max,
                                          spacing: 8,
                                          children: [
                                            RatingBarIndicator(
                                              itemBuilder:
                                                  (context,
                                                  index) =>
                                                  Icon(
                                                    Icons
                                                        .star_rounded,
                                                    color: AppColors.warning,
                                                  ),
                                              direction:
                                              Axis.horizontal,
                                              rating: 1.0,
                                              unratedColor:
                                              AppColors.black20,
                                              itemCount: 5,
                                              itemSize: 14.0,
                                            ),
                                            Expanded(
                                              child:
                                              LinearPercentIndicator(
                                                percent: reviewsList
                                                    .where((e) =>
                                                '1' ==
                                                    e.rating.toString())
                                                    .toList()
                                                    .length /
                                                    reviewsList.length,
                                                lineHeight: 4.0,
                                                animation: true,
                                                animateFromLastPercent:
                                                true,
                                                progressColor:
                                                AppColors.warning,
                                                backgroundColor:
                                                AppColors.black20,
                                                barRadius: Radius
                                                    .circular(
                                                    20.0),
                                                padding:
                                                EdgeInsets
                                                    .zero,
                                              ),
                                            ),
                                            Text(
                                              '${reviewsList.where((e) => '1' == e.rating.toString()).toList().length <= 9 ? '0' : ''}${reviewsList.where((e) => '1' == e.rating.toString()).toList().length.toString()}',
                                              textAlign:
                                              TextAlign.start,
                                              style: AppTextStyles
                                                  .bodyMedium().copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize:
                                                14.0,
                                                letterSpacing:
                                                0.0,
                                                fontWeight:
                                                FontWeight
                                                    .normal,
                                                height:
                                                1.5,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Builder(
                            builder: (context) {
                              final reviewList = reviewsList
                                  .toList()
                                  .take(10)
                                  .toList();
                              return Column(
                                mainAxisSize: MainAxisSize.min,
                                spacing: 20,
                                children: List.generate(
                                    reviewList.length,
                                        (reviewListIndex) {
                                      final reviewListItem =
                                      reviewList[reviewListIndex];
                                      return ReviewComponent(
                                          image: reviewListItem.reviewerAvatarUrls["96"],
                                          name: reviewListItem.reviewer,
                                          createdAt: reviewListItem.dateCreated.toString(),
                                          rate: reviewListItem.rating.toDouble(),
                                          isDivider: reviewListIndex !=
                                              reviewList.length - 1,
                                          description: reviewListItem.review);
                                    })
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

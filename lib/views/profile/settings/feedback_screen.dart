import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/widgets/main_button.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../constants/app_textstyles.dart';

class FeedbackScreen extends StatelessWidget {
  const FeedbackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileCubit,ProfileStates>(
      builder: (context,state) {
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
                  CustomAppBar(isBack: true,title: "feedback".tr(),),
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ListView(
                            padding: EdgeInsets.fromLTRB(0, 13.0, 0, 13.0,),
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
                                    mainAxisSize: MainAxisSize.max,
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text("give_feedback".tr(),
                                        textAlign: TextAlign.start,
                                        maxLines: 1,
                                        style: AppTextStyles.bodyMedium()
                                            .copyWith(
                                          fontFamily:
                                          'SF Pro Display',
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                          FontWeight.w600,
                                           height: 1.5,
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0, 8.0, 0.0, 8.0),
                                        child: Text("give_us_your_feedback".tr(),
                                          textAlign: TextAlign.start,
                                          maxLines: 1,
                                          style: AppTextStyles.bodyMedium()
                                              .copyWith(
                                            fontFamily:
                                            'SF Pro Display',
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                            FontWeight.normal,
                                             height: 1.5,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0, 0.0, 0.0, 16.0),
                                        child: Text("tell_us".tr(),
                                          textAlign: TextAlign.start,
                                          maxLines: 1,
                                          style: AppTextStyles.bodyMedium()
                                              .copyWith(
                                            fontFamily:
                                            'SF Pro Display',
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                            FontWeight.normal,
                                            height: 1.5,
                                          ),
                                        ),
                                      ),
                                      RatingBar.builder(
                                        onRatingUpdate: cubit.updateRating,
                                        itemBuilder: (context, index) => Icon(
                                          Icons.star_rounded,
                                          color: AppColors.warning,
                                        ),
                                        direction: Axis.horizontal,
                                        initialRating: cubit
                                            .rateBarValue,
                                        unratedColor: AppColors.black20,
                                        itemCount: 5,
                                        itemSize: 24.0,
                                        glowColor: AppColors.warning,
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(0.0, 26.0, 0.0, 0.0),
                                        child: Text("tell_us".tr(),
                                          textAlign: TextAlign.start,
                                          maxLines: 1,
                                          style: AppTextStyles.bodyMedium().copyWith(
                                            fontFamily:
                                            'SF Pro Display',
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                            FontWeight.normal,
                                            height: 1.5,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: EdgeInsetsDirectional
                                            .fromSTEB(
                                            0.0, 12.0, 0.0, 0.0),
                                        child: Form(
                                          key: cubit.feedbackFormKey,
                                          autovalidateMode: AutovalidateMode.disabled,
                                          child: SizedBox(
                                            width: double.infinity,
                                            child: TextFormField(
                                              controller: cubit.textController,
                                              autofocus: false,
                                              textInputAction: TextInputAction.next,
                                              obscureText: false,
                                              decoration: InputDecoration(
                                                isDense: true,
                                                hintText: "type_here".tr(),
                                                hintStyle: AppTextStyles.labelMedium()
                                                    .copyWith(
                                                  fontFamily: 'SF Pro Display',
                                                  fontSize: 16.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.normal,
                                                ),
                                                errorStyle: AppTextStyles.bodyMedium()
                                                    .copyWith(
                                                  fontFamily: 'SF Pro Display',
                                                  color: AppColors.error,
                                                  fontSize: 14.0,
                                                  letterSpacing: 0.0,
                                                ),
                                                enabledBorder:
                                                OutlineInputBorder(
                                                  borderSide:
                                                  BorderSide(
                                                    color: AppColors.black20,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius:
                                                  BorderRadius
                                                      .circular(
                                                      12.0),
                                                ),
                                                focusedBorder:
                                                OutlineInputBorder(
                                                  borderSide:
                                                  BorderSide(
                                                    color: AppColors.primaryText,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius: BorderRadius.circular(12.0),
                                                ),
                                                errorBorder: OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: AppColors.error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius: BorderRadius.circular(12.0),
                                                ),
                                                focusedErrorBorder:
                                                OutlineInputBorder(
                                                  borderSide: BorderSide(
                                                    color: AppColors.error,
                                                    width: 1.0,
                                                  ),
                                                  borderRadius: BorderRadius.circular(12.0),
                                                ),
                                                contentPadding:
                                                EdgeInsetsDirectional
                                                    .fromSTEB(
                                                    20.0,
                                                    16.5,
                                                    20.0,
                                                    16.5),
                                              ),
                                              style: AppTextStyles.bodyMedium()
                                                  .copyWith(
                                                fontFamily:
                                                'SF Pro Display',
                                                fontSize: 16.0,
                                                letterSpacing:
                                                0.0,
                                              ),
                                              maxLines: 4,
                                              cursorColor:AppColors.primaryText,
                                              validator: (value) {
                                                if(value == null || value.isEmpty){
                                                  return "required_field".tr();
                                                }
                                                return null;
                                              },
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: AppColors.primaryBackground,
                          ),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 16.0, 12.0, 24.0),
                            child: MainButton(
                              onPressed: () async {
                                if (cubit.feedbackFormKey.currentState == null ||
                                    !cubit.feedbackFormKey.currentState!.validate()) {
                                  return;
                                }
                                await launchUrl(Uri(
                                    scheme: 'mailto',
                                    path: "info@lavanda-sa.com",
                                    query: {
                                      'body':
                                      cubit.textController.text,
                                    }
                                        .entries
                                        .map((MapEntry<String, String>
                                    e) =>
                                    '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}')
                                        .join('&')));
                              },
                              text: "submit_feedback".tr()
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
    );
  }
}

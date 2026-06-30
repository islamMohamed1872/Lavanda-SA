import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/controllers/register/register_states.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_textstyles.dart';
import '../../controllers/register/register_cubit.dart';
import '../../util/util.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/main_button.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();
  final registerFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<RegisterCubit,RegisterStates>(
        builder: (context, state) {
          final cubit = RegisterCubit.get(context);
          return Scaffold(
            body: SafeArea(child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Form(
                      key: registerFormKey,
                      child: Column(
                        children: [
                          /// skip button
                          Align(
                            alignment: AlignmentDirectional(1.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 10.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.go("/home");
                                },
                                child: Container(
                                  decoration: BoxDecoration(),
                                  child: Padding(
                                    padding: EdgeInsets.all(10.0),
                                    child: Text(
                                      "skip_button".tr(),
                                      textAlign: TextAlign.end,
                                      maxLines: 1,
                                      style: AppTextStyles
                                          .bodyMedium().copyWith(
                                        fontFamily: 'SF Pro Display',
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.normal,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          /// sign up title
                          Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 8.0),
                              child: Text(
                                "signup_title".tr(),
                                textAlign: TextAlign.center,
                                style: AppTextStyles
                                    .bodyMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: 28.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ),
                          /// welcome message
                          Align(
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 34.0),
                              child: Text(
                                "signup_welcome_message".tr(),
                                textAlign: TextAlign.center,
                                style: AppTextStyles
                                    .bodyMedium().copyWith(
                                  fontFamily: 'SF Pro Display',
                                  color: AppColors.black30,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.normal,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ),
                          /// username field
                          Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 12.0, 0.0),
                              child: CustomTextField(
                                controller: usernameController,
                                label: "username_placeholder".tr(),
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "required_field".tr();
                                  }
                                  return null;
                                },
                              )
                          ),
                          /// email field
                          Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 20.0, 12.0, 0.0),
                              child: CustomTextField(
                                controller: emailController,
                                label: "email_address_placeholder".tr(),
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "required_field".tr();
                                  }
                                  return null;
                                },
                              )
                          ),
                          /// password
                          Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 20.0, 12.0, 0.0),
                              child: CustomTextField(
                                controller: passwordController,
                                label: "password_placeholder".tr(),
                                keyboardType: TextInputType.emailAddress,
                                suffixIcon: IconButton(
                                  onPressed: (){
                                    cubit.togglePasswordVisibility();
                                  },
                                  icon: Icon(
                                    cubit.hidePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 20.0,
                                  ),
                                ),
                                obscureText: cubit.hidePassword,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "required_field".tr();
                                  }
                                  return null;
                                },
                              )
                          ),
                          ///confirm password
                          Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 20.0, 12.0, 0.0),
                              child: CustomTextField(
                                controller: confirmPasswordController,
                                label: "confirm_password_placeholder".tr(),
                                suffixIcon: IconButton(
                                  onPressed: (){
                                    cubit.togglePasswordVisibility();
                                  },
                                  icon: Icon(
                                    cubit.hidePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    size: 20.0,
                                  ),
                                ),
                                obscureText: cubit.hidePassword,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "required_field".tr();
                                  }
                                  else if(passwordController.text != confirmPasswordController.text){
                                    return "password_miss_match".tr();
                                  }
                                  return null;
                                },
                              )
                          ),
                          /// privacy and policy
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 20.0, 12.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              spacing: 10,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    cubit.togglePrivacyAndPolicy();
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(),
                                    child: Builder(
                                      builder: (context) {
                                        if (cubit.isPrivacyChecked) {
                                          return Container(
                                            width: 20.0,
                                            height: 20.0,
                                            decoration: BoxDecoration(
                                              color: AppColors
                                                  .primary,
                                              borderRadius:
                                              BorderRadius.circular(6.0),
                                            ),
                                            alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                            child: Icon(
                                              Icons.done_rounded,
                                              color: Colors.white,
                                              size: 14.0,
                                            ),
                                          );
                                        } else {
                                          return Container(
                                            width: 20.0,
                                            height: 20.0,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                              BorderRadius.circular(6.0),
                                              border: Border.all(
                                                color: AppColors
                                                    .black20,
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    await launchURL(AppConstants.privacyPolicyUrl);
                                  },
                                  child: RichText(
                                    textScaler: MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: "i_accept".tr(),
                                          style: AppTextStyles
                                              .bodyMedium().copyWith(
                                            fontFamily: 'SF Pro Display',
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                          ),
                                        ),
                                        TextSpan(
                                          text: "terms_and_privacy_policy".tr(),
                                          style: AppTextStyles
                                              .bodyMedium().copyWith(
                                            fontFamily: 'SF Pro Display',
                                            color: AppColors
                                                .primary,
                                            fontSize: 16.0,
                                            letterSpacing: 0.0,
                                          ),
                                        )
                                      ],
                                      style: AppTextStyles
                                          .bodyMedium().copyWith(
                                        fontFamily: 'SF Pro Display',
                                        fontSize: 16.0,
                                        letterSpacing: 0.0,
                                      ),
                                    ),
                                    textAlign: TextAlign.start,
                                  ),
                                ),
                              ]
                            ),
                          ),

                          /// login button
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 40.0, 12.0, 12.0),
                            child: MainButton(
                              isLoading: state is RegisterLoadingState,
                              onPressed: () async {
                                if(registerFormKey.currentState!.validate()){
                                  cubit.register(
                                      username: usernameController.text,
                                      email: emailController.text,
                                      password: passwordController.text);
                                }
                              },
                              text: "signup_button".tr(),
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 12.0, 0.0, 24.0),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      focusColor: Colors.transparent,
                      hoverColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        context.pop();
                      },
                      child: RichText(
                        textScaler: MediaQuery.of(context).textScaler,
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "already_have_account_message".tr(),
                              style: AppTextStyles
                                  .bodyMedium().copyWith(
                                fontFamily: 'SF Pro Display',
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                              ),
                            ),
                            TextSpan(
                              text: "signin_button".tr(),
                              style: AppTextStyles
                                  .bodyMedium().copyWith(
                                fontFamily: 'SF Pro Display',
                                color: AppColors.primary,
                                fontSize: 16.0,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                              ),
                            )
                          ],
                          style: AppTextStyles.bodyMedium().copyWith(
                            fontFamily: 'SF Pro Display',
                            letterSpacing: 0.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              ],
            )),
          );
        },
        listener: (context, state) {
          if(state is RegisterSuccessState){
            context.go("/login");
          }
        },
    );
  }
}

import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/login/login_cubit.dart';
import 'package:lavanda/controllers/login/login_states.dart';
import 'package:lavanda/widgets/custom_text_field.dart';
import 'package:lavanda/widgets/main_button.dart';

import '../../util/app_toast.dart';
import '../../util/util.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final loginFormKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit,LoginStates>(
      builder: (context,state) {
        final cubit = LoginCubit.get(context);
        return Scaffold(
          body: SafeArea(child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: loginFormKey,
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
                                context.go("/screens-holder");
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
                        /// login title
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 10.0, 0.0, 8.0),
                            child: Text(
                              "login_title".tr(),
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
                             "login_welcome_message".tr(),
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
                        /// email field
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 0.0, 12.0, 0.0),
                          child: CustomTextField(
                            controller: emailController,
                            label: "username_email_placeholder".tr(),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "required_field".tr();
                              }
                              return null;
                            },
                          )
                        ),
                        /// password field
                        Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 20.0, 12.0, 0.0),
                            child: CustomTextField(
                              controller: passwordController,
                              obscureText: cubit.hidePassword,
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
                              label: "password_placeholder".tr(),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "required_field".tr();
                                }
                                return null;
                              },
                            )
                        ),
                        /// forget password
                        Align(
                          alignment: AlignmentDirectional(1.0, 0.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 20.0, 12.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                await launchURL(
                                    '${AppConstants.baseUrl}${AppConstants.forgotPasswordUrl}');
                              },
                              child: Text(
                                "forgot_password_button".tr(),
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
                        /// login button
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 40.0, 12.0, 12.0),
                          child: MainButton(
                            isLoading:state is LoginLoadingState || state is GetCustomerLoadingState ,
                            onPressed: () async {
                              if(loginFormKey.currentState!.validate()){
                                cubit.login(
                                    username: emailController.text,
                                    password: passwordController.text);
                              }
                            },
                            text: "login_button".tr(),
                          )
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
                      context.push("/register");
                    },
                    child: RichText(
                      textScaler: MediaQuery.of(context).textScaler,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "dont_have_account_message".tr(),
                            style: AppTextStyles
                                .bodyMedium().copyWith(
                              fontFamily: 'SF Pro Display',
                              fontSize: 16.0,
                              letterSpacing: 0.0,
                            ),
                          ),
                          TextSpan(
                            text: "signup_button".tr(),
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
        if(state is GetCustomerSuccessState){
          context.go("/screens-holder");
        }
        if (state is LoginErrorState) {
          AppToast.show(message:state.message,isError: true);
        }
      },
    );
  }
}

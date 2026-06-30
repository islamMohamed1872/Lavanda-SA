import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/views/profile/widgets/delete_account_dialog.dart';
import 'package:lavanda/widgets/main_button.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../constants/app_colors.dart';
import '../../../services/session_manager.dart';
import '../../../util/app_toast.dart';
import '../../../widgets/app_divider.dart';
import '../../cart/widgets/cart_appbar.dart';
import '../widgets/profile_item.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
              CustomAppBar(isBack: true,title: "settings".tr(),),
              AppDivider(),
              ProfileItem(
                icon: 'assets/images/privacy_policy.svg',
                title: "privacy_and_policy".tr(),
                onTap: ()async{
                  final uri = Uri.parse(AppConstants.privacyPolicyUrl);

                  if (await canLaunchUrl(uri)) {
                    await launchUrl(
                      uri,
                      mode: LaunchMode.inAppBrowserView,
                    );
                  } else {
                    throw 'Could not open privacy policy';
                  }
                  },
              ),
              ProfileItem(
                icon: 'assets/images/contact_us.svg',
                title: "contact_us".tr(),
                onTap: ()=> _handleAuthAction(
                  context: context,
                  onAuthenticated: () {
                    context.push("/contact-us");
                  },
                ),
              ),
              ProfileItem(
                icon: 'assets/images/rate_us.svg',
                title: "rate_us".tr(),
                onTap: () => _handleAuthAction(
                  context: context,
                  onAuthenticated: ()async {
                   await ProfileCubit.get(context).requestReview();
                  },
                ),
              ),
              // ProfileItem(
              //   icon: 'assets/images/about_us.svg',
              //   title: "about_us".tr(),
              //   onTap: (){
              //
              //   },
              // ),
              ProfileItem(
                icon: 'assets/images/feedback.svg',
                title: "feedback".tr(),
                showDivider: SessionManager().isLoggedIn,
                onTap: () => _handleAuthAction(
                  context: context,
                  onAuthenticated: () {
                    context.push("/feedback");
                  },
                ),
              ),
              if(SessionManager().isLoggedIn)
              BlocConsumer<ProfileCubit,ProfileStates>(
                builder: (context,state) {
                  final cubit = ProfileCubit.get(context);
                  return ProfileItem(
                    icon: 'assets/images/delete_account.svg',
                    title: "delete_account".tr(),
                    showDivider: !SessionManager().isLoggedIn,
                    onTap: () => _handleAuthAction(
                      context: context,
                      onAuthenticated: () async{
                        await showModalBottomSheet(
                        isScrollControlled: true,
                        backgroundColor:
                        Colors.transparent,
                        enableDrag: false,
                        context: context,
                        builder: (context) {
                          return Padding(
                            padding: MediaQuery.viewInsetsOf(context),
                            child: DeleteAccountDialog(
                              onTapYes: () async {
                                cubit.deleteAccount();
                              },
                            ),
                          );
                        },
                        );
                      },
                    ),
                  );
                },
                listener: (context, state) {
                  if(state is DeleteAccountSuccessState){
                    Navigator.pop(context);
                    context.go("/login");
                  }
                },
              ),
              const Spacer(),
              BlocConsumer<ProfileCubit,ProfileStates>(
                builder: (context,state) {
                  final cubit = ProfileCubit.get(context);
                  return Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                        12.0, 16.0, 12.0, 24.0),
                    child: MainButton(
                      isLoading: state is LogoutLoadingState,
                        text:SessionManager().isLoggedIn? "logout".tr():"login".tr(),
                        onPressed: () {
                          if(SessionManager().isLoggedIn){
                            cubit.logout();
                          }
                          else{
                            context.go("/login");
                          }
                        },
                    ),
                  );
                },
                listener: (context, state) {
                  if(state is LogoutSuccessState){
                    context.go("/login");
                  }
                },
              )
            ],
          ),
        ),
      ),
    );
  }
  void _handleAuthAction({
    required BuildContext context,
    required VoidCallback onAuthenticated,
  }) {
    if (SessionManager().isLoggedIn) {
      onAuthenticated();
    } else {
      AppToast.show(
        message: "please_login_first".tr(),
      );
    }
  }
}

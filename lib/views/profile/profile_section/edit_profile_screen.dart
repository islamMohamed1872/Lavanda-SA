import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_textstyles.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/views/cart/widgets/cart_appbar.dart';
import 'package:lavanda/views/profile/widgets/profile_text_field.dart';
import 'package:lavanda/widgets/main_button.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileStates>(
      builder: (context, state) {
        print(state);
        final cubit = ProfileCubit.get(context);
        final user = SessionManager().currentUser;

        /// 🔒 Safety check
        if (user == null) {
          return Scaffold(
            body: Center(
              child: Text("please_login_first".tr()),
            ),
          );
        }

        return Scaffold(
          backgroundColor: AppColors.primaryBackground,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppBar(
                  isBack: true,
                  title: "edit_profile".tr(),
                ),

                Expanded(
                  child: Form(
                    key: cubit.editProfileFormKey,
                    child: ListView(
                      padding: const EdgeInsets.symmetric(vertical: 22),
                      children: [
                        ProfileTextField(
                          controller: cubit.firstNameController,
                          label: "first_name",
                          hint: "enter_first_name",
                          validator: requiredNameValidator,
                        ),

                        const SizedBox(height: 24),

                        ProfileTextField(
                          controller: cubit.lastNameController,
                          label: "last_name",
                          hint: "enter_last_name",
                          validator: requiredNameValidator,
                          action: TextInputAction.done,
                        ),

                        const SizedBox(height: 24),

                        ProfileTextField(
                          controller: cubit.emailController,
                          label: "email",
                          hint: "email",
                          readOnly: true,
                        ),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 16, 12, 24),
                  child: MainButton(
                    isLoading: state is EditProfileLoadingState,
                    text: "save".tr(),
                    onPressed: () {
                      if (!cubit.editProfileFormKey.currentState!.validate()) {
                        return;
                      }
                      cubit.updateProfile();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {
        if(state is EditProfileSuccessState){
          context.pop();
        }
      },
    );
  }
  String? requiredNameValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "required_field".tr();
    }

    if (value.trim().length < 2) {
      return "invalid_name".tr();
    }

    return null;
  }

}

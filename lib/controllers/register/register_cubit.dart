import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/api_constants.dart';
import 'package:lavanda/controllers/register/register_states.dart';
import 'package:lavanda/services/network/dio_helper.dart';
import 'package:lavanda/util/app_toast.dart';

import '../../constants/app_const.dart';
import '../../models/user_model.dart';
import '../../services/session_manager.dart';
import '../../services/token_decoder.dart';

class RegisterCubit extends Cubit<RegisterStates>{
  RegisterCubit() : super(RegisterInitialState());
  static RegisterCubit get(context) => BlocProvider.of(context);

  bool hidePassword = true;
  bool isPrivacyChecked = false;
  void togglePasswordVisibility(){
    hidePassword = !hidePassword;
    emit(TogglePasswordVisibility());
  }
  void togglePrivacyAndPolicy(){
    isPrivacyChecked = !isPrivacyChecked;
    emit(TogglePrivacyAndPolicy());
  }

  void register({
    required String username,
    required String email,
    required String password,
}){
    emit(RegisterLoadingState());
    DioHelper.postData(
        url: ApiConstants.registerUrl, data: {
      "email": email,
      "username": username,
      "password": password,
      "billing": {
        "email": email
      }
    }
    ).then((onValue)async{
      print(onValue);
      emit(RegisterSuccessState());
    }).catchError((onError){
      print(onError);
      final message = mapRegisterError(onError);
      AppToast.show(message: message,isError: true);
      emit(RegisterErrorState());
    });
  }

  String mapRegisterError(dynamic error) {
    try {
      final data = error.response?.data;
      final code = data['code'];

      switch (code) {
        case 'registration-error-email-exists':
          return 'register_email_exists'.tr();

        case 'registration-error-username-exists':
          return 'register_username_exists'.tr();

        case 'registration-error-invalid-email':
          return 'register_invalid_email'.tr();

        case 'registration-error-password-too-weak':
          return 'register_weak_password'.tr();

        default:
          return 'register_unknown_error'.tr();
      }
    } catch (_) {
      return 'register_unknown_error'.tr();
    }
  }


}
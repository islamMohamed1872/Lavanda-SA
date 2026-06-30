import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/api_constants.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/controllers/login/login_states.dart';
import 'package:lavanda/services/network/dio_helper.dart';
import 'package:lavanda/services/token_decoder.dart';

import '../../models/user_model.dart';
import '../../services/session_manager.dart';

class LoginCubit extends Cubit<LoginStates>{
  LoginCubit() : super(LoginInitialState());
  static LoginCubit get(context) => BlocProvider.of(context);

  bool hidePassword = true;
  void togglePasswordVisibility(){
    hidePassword = !hidePassword;
    emit(TogglePasswordVisibility());
  }

  void login({
    required String username,
    required String password,
  }) {
    emit(LoginLoadingState());

    DioHelper.postData(
      url: ApiConstants.loginUrl,
      data: {
        "username": username,
        "password": password,
      },
    ).then((onValue) async {
      final user = UserModel.fromLoginJson(onValue.data);
      user.id = await tokenDecoder(user.token);

      SessionManager().setUser(user);

      emit(LoginSuccessState());
      getCustomer(userId: user.id, token: user.token);


    }).catchError((error) {

      String errorMessage = "default".tr();

      if (error.response != null && error.response.data != null) {
        final data = error.response.data;

        switch (data["code"]) {
          case "[jwt_auth] incorrect_password":
            errorMessage = "incorrect_password".tr();
            break;

          case "[jwt_auth] invalid_username":
            errorMessage = "invalid_username".tr();
            break;

          case "[jwt_auth] invalid_email":
            errorMessage = "invalid_email".tr();
            break;

          default:
            errorMessage = data["message"] ?? errorMessage;
        }
      }

      emit(LoginErrorState(errorMessage));
    });
  }
  void getCustomer({
    required String? userId,
    required String token,
  }) {
    emit(GetCustomerLoadingState());
    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;
    DioHelper.getData(
      url: "${ApiConstants.getCustomerUrl}/$userId?consumer_key=$consumerKey&consumer_secret=$consumerSecret",
    ).then((res) {
      print(res);
      final fullUser = UserModel.fromCustomerJson(res.data, token);
      SessionManager().setUser(fullUser);
      emit(GetCustomerSuccessState());
    }).catchError((error) {
      print(error);
      emit(GetCustomerErrorState());
    });
  }
}
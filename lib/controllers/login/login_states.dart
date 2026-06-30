abstract class LoginStates{}

class LoginInitialState extends LoginStates{}

class TogglePasswordVisibility extends LoginStates{}

class LoginLoadingState extends LoginStates{}
class LoginSuccessState extends LoginStates{}
class LoginErrorState extends LoginStates {
  final String message;
  LoginErrorState(this.message);
}

class GetCustomerLoadingState extends LoginStates{}
class GetCustomerSuccessState extends LoginStates{}
class GetCustomerErrorState extends LoginStates{}
abstract class RegisterStates{}

class RegisterInitialState extends RegisterStates{}

class TogglePasswordVisibility extends RegisterStates{}
class TogglePrivacyAndPolicy extends RegisterStates{}

class RegisterLoadingState extends RegisterStates{}
class RegisterSuccessState extends RegisterStates{}
class RegisterErrorState extends RegisterStates{}


class GetCustomerLoadingState extends RegisterStates{}
class GetCustomerSuccessState extends RegisterStates{}
class GetCustomerErrorState extends RegisterStates{}


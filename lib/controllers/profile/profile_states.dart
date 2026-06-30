abstract class ProfileStates{}

class ProfileInitialState extends ProfileStates{}

class EditProfileLoadingState extends ProfileStates{}
class EditProfileSuccessState extends ProfileStates{}
class EditProfileErrorState extends ProfileStates{}

class GetOrdersLoadingState extends ProfileStates{}
class GetOrdersSuccessState extends ProfileStates{}
class GetOrdersErrorState extends ProfileStates{}

class GetOrderDetailsLoadingState extends ProfileStates{}
class GetOrderDetailsSuccessState extends ProfileStates{}
class GetOrderDetailsErrorState extends ProfileStates{}

class UpdateOrderLoadingState extends ProfileStates{}
class UpdateOrderSuccessState extends ProfileStates{}
class UpdateOrderErrorState extends ProfileStates{}

class CancelOrderLoadingState extends ProfileStates{}
class CancelOrderSuccessState extends ProfileStates{}
class CancelOrderErrorState extends ProfileStates{}

class ChangeBackState extends ProfileStates{}
class ChangeMainProcessState extends ProfileStates{}
class SelectPaymentGatewayState extends ProfileStates{}

class ProfileFavLoadedState extends ProfileStates{}
class ProfileFavUpdatedState extends ProfileStates{}

class UpdateRatingState extends ProfileStates{}

class DeleteAccountLoadingState extends ProfileStates{}
class DeleteAccountSuccessState extends ProfileStates{}
class DeleteAccountErrorState extends ProfileStates{}

class LogoutLoadingState extends ProfileStates{}
class LogoutSuccessState extends ProfileStates{}
class LogoutErrorState extends ProfileStates{}

class PayWithPayMobLoadingState extends ProfileStates{}
class PayWithPayMobSuccessState extends ProfileStates{
  final String iframeUrl;
  PayWithPayMobSuccessState(this.iframeUrl);
}
class PayWithPayMobErrorState extends ProfileStates{}

class PayWithTamaraLoadingState extends ProfileStates{}
class PayWithTamaraErrorState extends ProfileStates{}
class PayWithTamaraSuccessState extends ProfileStates{
  final String url;
  PayWithTamaraSuccessState(this.url);
}

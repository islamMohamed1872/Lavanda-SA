abstract class CartStates{}

class CartInitialSate extends CartStates{}

class ChangeMainProcessState extends CartStates{}

class GetCartLoadingState extends CartStates{}
class GetCartSuccessState extends CartStates{}
class GetCartErrorState extends CartStates{}

class UpdateCartLoadingState extends CartStates{}
class UpdateCartSuccessState extends CartStates{}
class UpdateCartErrorState extends CartStates{}

class DeleteCartLoadingState extends CartStates{}
class DeleteCartSuccessState extends CartStates{}
class DeleteCartErrorState extends CartStates{}

class ChangeDifferentShippingState extends CartStates{}

class GetPaymentGatewaysLoadingState extends CartStates{}
class GetPaymentGatewaysSuccessState extends CartStates{}
class GetPaymentGatewaysErrorState extends CartStates{}

class ChangeSelectedPaymentGatewayState extends CartStates{}

class ChangeSelectedCountryState extends CartStates{}
class ChangeSelectedStateState extends CartStates{}
class ChangeSelectedCountryCodeState extends CartStates{}
class UpdatePhoneState extends CartStates{}

class GetAllCountriesLoadingState extends CartStates{}
class GetAllCountriesSuccessState extends CartStates{}
class GetAllCountriesErrorState extends CartStates{}

class UserLoggedOutState extends CartStates{}

class EditShippingAddressSLoadingState extends CartStates{}
class EditShippingAddressSuccessState extends CartStates{}
class EditShippingAddressErrorState extends CartStates{}

class EditBillingAddressSLoadingState extends CartStates{}
class EditBillingAddressSuccessState extends CartStates{}
class EditBillingAddressErrorState extends CartStates{}

class GetCouponsLoadingState extends CartStates{}
class GetCouponsSuccessState extends CartStates{}
class GetCouponsErrorState extends CartStates{}

class ApplyCouponLoadingState extends CartStates{}
class ApplyCouponSuccessState extends CartStates{}
class ApplyCouponErrorState extends CartStates{}

class RemoveCouponLoadingState extends CartStates{}
class RemoveCouponSuccessState extends CartStates{}
class RemoveCouponErrorState extends CartStates{}

class PayWithTamaraLoadingState extends CartStates{}
class PayWithTamaraSuccessState extends CartStates{
  final String url;
  PayWithTamaraSuccessState(this.url);
}
class PayWithTamaraErrorState extends CartStates{}

class CreateOrderLoadingState extends CartStates{}
class CreateOrderSuccessState extends CartStates{}
class CreateOrderErrorState extends CartStates{}

class PayWithPayMobLoadingState extends CartStates{}
class PayWithPayMobSuccessState extends CartStates{
  final String iframeUrl;
  PayWithPayMobSuccessState(this.iframeUrl);
}
class PayWithPayMobErrorState extends CartStates{}

class UpdateOrderLoadingState extends CartStates{}
class UpdateOrderSuccessState extends CartStates{}
class UpdateOrderErrorState extends CartStates{}

class CartClearedState extends CartStates{}











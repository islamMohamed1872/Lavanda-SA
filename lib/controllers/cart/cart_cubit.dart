import 'dart:convert';
import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_paymob/flutter_paymob.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/controllers/cart/cart_states.dart';
import 'package:lavanda/models/cart_model.dart';
import 'package:lavanda/models/payment_gateway_model.dart';
import 'package:lavanda/models/shipping_model.dart';
import 'package:lavanda/util/app_toast.dart';
import 'package:lavanda/util/form_field_controller.dart';
import 'package:lavanda/util/util.dart';
import 'package:tamara_flutter_sdk/tamara_sdk.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/api_constants.dart';
import '../../models/billing_model.dart';
import '../../models/country_model.dart';
import '../../models/coupon_model.dart';
import '../../models/order_model.dart';
import '../../services/network/dio_helper.dart';
import '../../services/session_manager.dart';
import '../../services/storage/cache_helper.dart';
import '../profile/profile_cubit.dart';

class CartCubit extends Cubit<CartStates>{
  CartCubit() : super(CartInitialSate());
  static CartCubit get(context) => BlocProvider.of(context);

  CartModel? cartModel;
  List<CartItem> cart = [];
  bool mainProcess = false;

  void changeMainProcess(){
    mainProcess = !mainProcess;
    emit(ChangeMainProcessState());
  }

  Future<void> getCart() async {
    if (!SessionManager().isLoggedIn) return;

    emit(GetCartLoadingState());

    try {
      final response = await DioHelper.getData(
        url: ApiConstants.getCartUrl,
        token: SessionManager().currentUser!.token,
      );

      // 🔑 Extract nonce from headers
      final nonce =
          response.headers.value('nonce') ??
              response.headers.value('Nonce') ??
              response.headers.value('x-wc-store-api-nonce');
      print(nonce);
      if (nonce != null) {
        await CacheHelper.saveData(
          key: "CART_NONCE",
          value: nonce,
        );
      }

      // 🛒 Update cart
      cartModel = CartModel.fromJson(response.data);
      cart = List<CartItem>.from(cartModel!.items);

      // 💾 Cache locally
      await CacheHelper.saveData(
        key: "CACHED_CART_MODEL",
        value: cartModel!.toJson(),
      );

      await CacheHelper.saveData(
        key: "CACHED_CART",
        value: cart.map((e) => e.toJson()).toList(),
      );

      emit(GetCartSuccessState());
    } on DioException catch (error) {
      final statusCode = error.response?.statusCode;
      final errorCode = error.response?.data?['code'];

      // 🔐 Token expired
      if (statusCode == 403 && errorCode == 'jwt_auth_invalid_token') {
        forceLogout();
        return;
      }
      emit(GetCartErrorState());
    } catch (error) {
      print(error);
      emit(GetCartErrorState());
    }
  }

  Future<void> loadCartFromCache() async {
    final data = await CacheHelper.getData(key: "CACHED_CART");
    final data2 = await CacheHelper.getData(key: "CACHED_CART_MODEL");
    if (data != null && data is List&&data2!=null&&data2 is Map) {
      cart = data.map((e) => CartItem.fromJson(e)).toList();
      cartModel = CartModel.fromJson(data2);
      emit(GetCartSuccessState()); // show instantly
      getCart();
    }
    else{
      getCart();
    }
  }

  void updateCartFromAddToCart(List<CartItem> newCart,CartModel model){
    cart = List.from(newCart);
    cartModel = model;
    CacheHelper.saveData(
      key: "CACHED_CART_MODEL",
      value: cartModel!.toJson(),
    );
    CacheHelper.saveData(
      key: "CACHED_CART",
      value: cart.map((e) => e.toJson()).toList(),
    );
    emit(GetCartSuccessState());
  }
  List<String> updatingItemKey = [];

  Future<void> updateCartItem({
    required String id,
    required String quantity,
    required String keyId,
    required int index,
  }) async {
    updatingItemKey.add(keyId);
    emit(UpdateCartLoadingState());

    try {
      await _updateRequest(id, quantity, keyId, index);
      emit(UpdateCartSuccessState());
    } catch (e) {
      // 🔁 Retry once after refreshing nonce
      try {
        final newNonce = await refreshNonce();
        if (newNonce == null) throw e;

        await _updateRequest(id, quantity, keyId, index);
        emit(UpdateCartSuccessState());
      } catch (e) {
        emit(UpdateCartErrorState());
      }
    } finally {
      updatingItemKey.remove(keyId);
    }
  }

  Future<void> _updateRequest(
      String id,
      String quantity,
      String keyId,
      int index,
      ) async {
    final nonce = await CacheHelper.getData(key: "CART_NONCE");

    final response = await DioHelper.putData(
      url: "${ApiConstants.updateCartUrl}/$keyId",
      token: SessionManager().currentUser!.token,
      headers: {
        "Nonce": nonce.toString(),
        "nonce": nonce.toString(),
      },
      data: {
        "quantity": int.parse(quantity),
      },
    );

    final newNonce =
    response.headers.value('x-wc-store-api-nonce');
    if (newNonce != null) {
      await CacheHelper.saveData(key: "CART_NONCE", value: newNonce);
    }

    final updatedItem = CartItem.fromJson(response.data);

    if (index != -1) cart[index] = updatedItem;

    final modelIndex =
    cartModel!.items.indexWhere((e) => e.key == updatedItem.key);
    if (modelIndex != -1) {
      cartModel!.items[modelIndex] = updatedItem;
    }

    if (updatedItem.quantity == 0) {
      cart.removeWhere((e) => e.key == keyId);
      cartModel!.items.removeWhere((e) => e.key == keyId);
    }

    recalcCartTotals();

    await CacheHelper.saveData(
        key: "CACHED_CART_MODEL", value: cartModel!.toJson());
    await CacheHelper.saveData(
        key: "CACHED_CART", value: cart.map((e) => e.toJson()).toList());
  }


  Future<void> deleteCartItem({
    required String keyId,
  }) async {
    updatingItemKey.add(keyId);
    emit(DeleteCartLoadingState());

    try {
      await _deleteRequest(keyId);
      emit(DeleteCartSuccessState());
    } catch (e) {
      // 🔁 Retry once after nonce refresh
      try {
        final newNonce = await refreshNonce();
        if (newNonce == null) throw e;
        await _deleteRequest(keyId);
        emit(DeleteCartSuccessState());
      } catch (e) {
        emit(DeleteCartErrorState());
      }
    } finally {
      updatingItemKey.remove(keyId);
    }
  }


  Future<void> _deleteRequest(String keyId) async {
    final nonce = await CacheHelper.getData(key: "CART_NONCE");

    final response = await DioHelper.deleteData(
      url: "${ApiConstants.updateCartUrl}/$keyId",
      headers: {
        "Nonce": nonce.toString(),
        "nonce": nonce.toString(),
      },
      token: SessionManager().currentUser!.token
    );

    final newNonce =
    response.headers.value('x-wc-store-api-nonce');
    if (newNonce != null) {
      await CacheHelper.saveData(key: "CART_NONCE", value: newNonce);
    }

    cart.removeWhere((e) => e.key == keyId);
    cartModel!.items.removeWhere((e) => e.key == keyId);

    recalcCartTotals();

    await CacheHelper.saveData(
        key: "CACHED_CART_MODEL", value: cartModel!.toJson());
    await CacheHelper.saveData(
        key: "CACHED_CART", value: cart.map((e) => e.toJson()).toList());
  }


  void recalcCartTotals() {
    int sum = 0;
    CartModel cartModel = this.cartModel!;
    for (var item in cartModel.items) {
      sum += int.tryParse(item.totals.lineTotal) ?? 0;
    }

    cartModel = CartModel(
      items: cartModel.items,
      totals: CartTotals(
        totalDiscount: cartModel.totals.totalDiscount,
        totalPrice: sum.toString(),
        totalItems: sum.toString(),
        currencyCode: cartModel.totals.currencyCode,
        totalShipping: cartModel.totals.totalShipping,
        totalTax: cartModel.totals.totalTax,
      ),
      itemsCount: cartModel.items.length,
      needsPayment: cartModel.needsPayment,
      needsShipping: cartModel.needsShipping,
      paymentMethods: cartModel.paymentMethods,
      coupons: cartModel.coupons,
      fees: cartModel.fees,
      shippingPackages: cartModel.shippingPackages,
      crossSells: cartModel.crossSells,
      errors: cartModel.errors,
      billingAddress: cartModel.billingAddress,
      shippingAddress: cartModel.shippingAddress,
    );
    this.cartModel = cartModel;
  }

  Future<String?> refreshNonce() async {
    try {
      final response = await DioHelper.getData(
        url: ApiConstants.getCartUrl,
        token: SessionManager().currentUser!.token,
      );

      final newNonce =
          response.headers.value('nonce') ??
              response.headers.value('Nonce') ??
              response.headers.value('x-wc-store-api-nonce');
      print("newNonce :$newNonce");
      if (newNonce != null) {
        await CacheHelper.saveData(
            key: "CART_NONCE", value: newNonce);
      }

      return newNonce;
    } catch (e) {
      print(e);
      return null;
    }
  }

  /// checkout

  bool differentShipping =true;
  void changeDifferentShipping(){
    differentShipping = !differentShipping;
    emit(ChangeDifferentShippingState());
  }
  final TextEditingController couponController = TextEditingController();
  List<PaymentGatewayModel> paymentGatewaysList= [];
  String selectedPaymentGateway = "";
  void changeSelectedPaymentGateway(String value){
    selectedPaymentGateway = value;
    emit(ChangeSelectedPaymentGatewayState());
  }


  void getPaymentGateways() {
    if(paymentGatewaysList.isNotEmpty) return ;
    emit(GetPaymentGatewaysLoadingState());

    DioHelper.getData(
      url: ApiConstants.getPaymentGatewayUrl,
      queryParams: {
        'consumer_key': AppConstants.consumerKey,
        'consumer_secret': AppConstants.consumerSecret,
      },
    ).then((onValue) {
      paymentGatewaysList = (onValue.data as List)
          .map((e) => PaymentGatewayModel.fromJson(e))
          .where((e) => e.enabled&&e.id != 'paymob-main') // only enabled gateways
          .toList();

      emit(GetPaymentGatewaysSuccessState());
    }).catchError((onError) {
      print(onError);
      emit(GetPaymentGatewaysErrorState());
    });
  }

  /// add address
  final GlobalKey<FormState> addAddressFormKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController address1Controller = TextEditingController();
  final TextEditingController address2Controller = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController postalCodeController = TextEditingController();
  FormFieldController<String>? selectedCountryController;
  FormFieldController<String>? selectedStateController;
  FormFieldController? selectedCountryCodeController ;
  final TextEditingController countrySearchController =
  TextEditingController();
  final TextEditingController stateSearchController =
  TextEditingController();
  String? selectedCountry;
  String? selectedState;
  String? selectedCountryCode;
  void changeSelectedCountry(String? value){
    selectedCountry = value;
    emit(ChangeSelectedCountryState());
  }
  void changeSelectedState(String? value){
    selectedState = value;
    emit(ChangeSelectedStateState());
  }
  void changeSelectedCountryCode(String value){
    selectedCountryCode = value;
    emit(ChangeSelectedCountryCodeState());
  }
  void updatePhone(String value){
    phoneController.text = value;
    emit(UpdatePhoneState());
  }


  List<CountryModel> countries = [];
  final String CACHED_COUNTRIES = 'CACHED_COUNTRIES';

  void getAllCountries() async {
    if (countries.isNotEmpty) return;
    emit(GetAllCountriesLoadingState());

    try {
      /// 1️⃣ Try cache first
      final cachedData = await CacheHelper.getData(key: CACHED_COUNTRIES);

      if (cachedData != null && cachedData is List) {
        countries = cachedData
            .map((e) => CountryModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();

        emit(GetAllCountriesSuccessState());
        return;
      }

      /// 2️⃣ If no cache → API call
      final response = await DioHelper.getData(
        url: ApiConstants.getAllCountriesUrl,
        queryParams: {
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
      );

      countries = (response.data as List)
          .map((e) => CountryModel.fromJson(e))
          .toList();

      /// 3️⃣ Cache the result
      await CacheHelper.saveData(
        key: CACHED_COUNTRIES,
        value: countries.map((e) => e.toJson()).toList(),
      );

      emit(GetAllCountriesSuccessState());
    } catch (error) {
      print(error);
      emit(GetAllCountriesErrorState());
    }
  }
  void forceLogout() {
    SessionManager().clearSession(); // clear user, token, etc.
    CacheHelper.deleteData(key: "CACHED_CART");
    CacheHelper.deleteData(key: "CACHED_CART_MODEL");
    CacheHelper.deleteData(key: "CART_NONCE");

    emit(UserLoggedOutState()); // optional state
  }
  void editShippingAddress(){
    emit(EditShippingAddressSLoadingState());
    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;
    final data = {  "shipping": {
      "first_name": firstNameController.text,
      "last_name": lastNameController.text,
      "company": "",
      "address_1": address1Controller.text,
      "address_2": address2Controller.text,
      "city": cityController.text,
      "state": selectedState??"",
      "postcode": postalCodeController.text,
      "country": selectedCountry,
      "phone": "$selectedCountryCode${phoneController.text}"
    }
    };
    DioHelper.postData(
        url: "${ApiConstants.editShippingAddressUrl}/${SessionManager().currentUser!.id}?force=true&consumer_key=$consumerKey&consumer_secret=$consumerSecret",
        data: data,
    ).then((onValue)async{
      if (cartModel != null) {
        cartModel = cartModel!.copyWith(
          shippingAddress: _buildAddressFromForm(isShipping: true),
        );
      }
      final currentUser = SessionManager().currentUser;
      if (currentUser != null) {
        final updatedUser = currentUser.copyWith(
          firstName: firstNameController.text,
          lastName: lastNameController.text,
          shipping: _buildShippingFromForm(),
        );

        await SessionManager().setUser(updatedUser);
      }
      emit(EditShippingAddressSuccessState());
    }).catchError((onError){
      print(onError);
      emit(EditShippingAddressErrorState());
    });
  }

  void editBillingAddress(){
    emit(EditBillingAddressSLoadingState());
    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;
    print(selectedState);
    final data = {  "billing": {
      "first_name": firstNameController.text,
      "last_name": lastNameController.text,
      "company": "",
      "address_1": address1Controller.text,
      "address_2": address2Controller.text,
      "city": cityController.text,
      "state": selectedState??"",
      "postcode": postalCodeController.text,
      "country": selectedCountry,
      "phone": "$selectedCountryCode${phoneController.text}"
    }
    };
    DioHelper.postData(
      url: "${ApiConstants.editShippingAddressUrl}/${SessionManager().currentUser!.id}?force=true&consumer_key=$consumerKey&consumer_secret=$consumerSecret",
      data: data,
    ).then((onValue)async{
      if (cartModel != null) {
        cartModel = cartModel!.copyWith(
          billingAddress: _buildAddressFromForm(isShipping: false),
        );
      }
      final currentUser = SessionManager().currentUser;
      if (currentUser != null) {
        final updatedUser = currentUser.copyWith(
          firstName: firstNameController.text,
          lastName: lastNameController.text,
          billing: _buildBillingFromForm(),
        );

        await SessionManager().setUser(updatedUser);
      }
      emit(EditBillingAddressSuccessState());
    }).catchError((onError){
      print(onError);
      emit(EditBillingAddressErrorState());
    });
  }

  Address _buildAddressFromForm({required bool isShipping}) {
    print(selectedState);
    return Address(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      phone: "$selectedCountryCode${phoneController.text}",
      city: cityController.text,
      address1: address1Controller.text,
      address2: address2Controller.text,
      postCode: postalCodeController.text,
      country: selectedCountry ?? '',
      state: selectedState ?? '',
      email: isShipping ? '' : emailController.text,
    );
  }
  Billing _buildBillingFromForm() {
    print(selectedState);
    return Billing(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      address1: address1Controller.text,
      address2: address2Controller.text,
      city: cityController.text,
      state: selectedState ?? '',
      postcode: postalCodeController.text,
      country: selectedCountry ?? '',
      phone: "$selectedCountryCode${phoneController.text}",
    );
  }
  Shipping _buildShippingFromForm() {
    print(selectedState);
    return Shipping(
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      address1: address1Controller.text,
      address2: address2Controller.text,
      city: cityController.text,
      state: selectedState ?? '',
      postcode: postalCodeController.text,
      country: selectedCountry ?? '',
      phone: "$selectedCountryCode${phoneController.text}",
    );
  }


  void initAddressScreenFields({
    required Address address
})
  {
    firstNameController.text = address.firstName;
    lastNameController.text = address.lastName;
    address1Controller.text = address.address1;
    address2Controller.text = address.address2;
    cityController.text = address.city;
    postalCodeController.text = address.postCode;
    emailController.text = address.email;
    selectedCountry = address.country;
    phoneController.text = address.phone.substring(3);
    selectedState = address.state;
    selectedCountryCode = address.phone.substring(0,3);
  }

  /// coupon screen
  List<CouponModel> couponsList = [];
  void getCoupons(){
    emit(GetCouponsLoadingState());
    DioHelper.getData(url: ApiConstants.getCouponsUrl,
    queryParams: {
      'consumer_key': AppConstants.consumerKey,
      'consumer_secret': AppConstants.consumerSecret,
    },
    ).then((onValue){
      final List data = onValue.data as List;

      couponsList = data
          .map((e) => CouponModel.fromJson(
        Map<String, dynamic>.from(e),
      ))
          .toList();

      emit(GetCouponsSuccessState());
    }).catchError((onError){
      print(onError);
      emit(GetCouponsErrorState());
    });
  }

  Future<void> applyCoupon({
    bool isRetry = false,
    required int index,
  }) async {
    emit(ApplyCouponLoadingState());

    try {
      final nonce = await CacheHelper.getData(key: "CART_NONCE");

      await DioHelper.postData(
        url: ApiConstants.applyCouponsUrl,
        token: SessionManager().currentUser!.token,
        headers: {
          'nonce': nonce,
          'Nonce': nonce,
        },
        data: {
          'code': couponsList[index].code,
        },
      );

      if (cartModel == null) return;

      final coupon = couponsList[index];
      final subtotal = calculateSubtotal(cartModel!.items);

      double discount = 0;
      if (coupon.discountType == 'percent') {
        discount = subtotal * (toDouble(coupon.amount) / 100);
      } else {
        discount = toDouble(coupon.amount);
      }

      final updatedCoupons = [
        ...cartModel!.coupons,
        CartCouponModel(
          code: coupon.code,
          discount: discount.toStringAsFixed(2),
        ),
      ];

      final updatedModel = cartModel!.copyWith(
        coupon: updatedCoupons,
      );

      cartModel = updatedModel.copyWith(
        totals: recalculateTotals(model: updatedModel),
      );

      emit(ApplyCouponSuccessState());
    } catch (error) {
      final response = (error is DioException) ? error.response?.data : null;
      final errorCode = response?['code'];

      if (errorCode == 'woocommerce_rest_missing_nonce' && !isRetry) {
        await getCart();
        return applyCoupon(isRetry: true, index: index);
      }

      if (errorCode == 'woocommerce_rest_cart_coupon_error') {
        AppToast.show(message: "coupon_already_applied".tr());
        emit(ApplyCouponErrorState());
        return;
      }

      emit(ApplyCouponErrorState());
    }
  }


  CartTotals recalculateTotals({
    required CartModel model,
  }) {
    final subtotal = calculateSubtotal(model.items);
    final shipping = toDouble(model.totals.totalShipping);
    final tax = toDouble(model.totals.totalTax);

    final totalDiscount = model.coupons.fold(
      0.0,
          (sum, c) => sum + toDouble(c.discount),
    );

    final total = subtotal - totalDiscount + shipping + tax;

    return CartTotals(
      totalItems: subtotal.toStringAsFixed(2),
      totalDiscount: totalDiscount.toStringAsFixed(2),
      totalShipping: model.totals.totalShipping,
      totalTax: model.totals.totalTax,
      totalPrice: total.clamp(0, double.infinity).toStringAsFixed(2),
      currencyCode: model.totals.currencyCode,
    );
  }



  double toDouble(dynamic value) {
    if (value == null) return 0.0;
    return double.tryParse(value.toString()) ?? 0.0;
  }


  Future<void> removeCoupon({
    bool isRetry = false,
    required int index,
    required String code,
  }) async {
    emit(RemoveCouponLoadingState());

    try {
      final nonce = await CacheHelper.getData(key: "CART_NONCE");

      await DioHelper.postData(
        url: ApiConstants.removeCouponsUrl,
        token: SessionManager().currentUser!.token,
        headers: {
          'nonce': nonce,
          'Nonce': nonce,
        },
        data: {'code': code},
      );

      if (cartModel == null) return;

      final updatedCoupons = List<CartCouponModel>.from(cartModel!.coupons)
        ..removeAt(index);

      cartModel = cartModel!.copyWith(
        coupon: updatedCoupons,
        totals: recalculateTotals(
          model: cartModel!.copyWith(coupon: updatedCoupons),
        ),
      );

      emit(RemoveCouponSuccessState());
    } catch (error) {
      final  errorCode;
      if ((error is DioException)) {
        errorCode = error.response?.data?['code'];
      } else {
        errorCode = null;
      }

      if (errorCode == 'woocommerce_rest_missing_nonce' && !isRetry) {
        await getCart();
        return removeCoupon(isRetry: true, index: index, code: code);
      }

      emit(RemoveCouponErrorState());
    }
  }

  double calculateSubtotal(List<CartItem> items) {
    return items.fold(
      0.0,
          (sum, item) => sum + toDouble(item.totals.lineSubtotal),
    );
  }

  /// payment gateways integrating
  OrderModel? orderModel;
  void createOrder({
    required isPaid
}) {
    emit(CreateOrderLoadingState());
    final selectedGateway = paymentGatewaysList.firstWhere(
          (e) => e.id == selectedPaymentGateway,
      orElse: () => paymentGatewaysList.first,
    );
    // ✅ Line items
    final lineItems = cartModel!.items.map((item) => {
      "product_id": item.id,
      "quantity": item.quantity,
    }).toList();

    // ✅ Selected shipping rate only
    final shippingRates = cartModel!.shippingPackages.first.shippingRates;

    final selectedRate =shippingRates.isNotEmpty? shippingRates.firstWhere(
          (r) => r.selected,
      orElse: () => shippingRates.first, // fallback
    ):"";

    final shippingLines =selectedRate is ShippingRateModel? [
      {
        "method_id": selectedRate.methodId,
        "method_title": selectedRate.name,
        "total": divideBy100(selectedRate.price),
      }
    ]:[];

    // ✅ Coupons
    final couponLines = cartModel!.coupons.map((c) => {
      "code": c.code,
    }).toList();
    print({
      "payment_method": selectedGateway.id,//selectedGateway.id,
      "payment_method_title": selectedGateway.title,//selectedGateway.title,
      "set_paid": isPaid,
      "customer_id": SessionManager().currentUser!.id,
      "billing": cartModel!.billingAddress.toJson(),
      "shipping": cartModel!.shippingAddress.toJson(),
      "line_items": lineItems,
      "shipping_lines": shippingLines,
      "coupon_lines": couponLines,
    });
    DioHelper.postData(
      url: ApiConstants.createOrdersUrl,
      queryParams: {
        'consumer_key': AppConstants.consumerKey,
        'consumer_secret': AppConstants.consumerSecret,
      },
      data: {
        "payment_method": selectedGateway.id,//selectedGateway.id,
        "payment_method_title": selectedGateway.title,
        "set_paid": isPaid,
        if(isPaid)
        "status": "processing",
        "customer_id": SessionManager().currentUser!.id,
        "billing": cartModel!.billingAddress.toJson(),
        "shipping": cartModel!.shippingAddress.toJson(),
        "line_items": lineItems,
        "shipping_lines": shippingLines,
        "coupon_lines": couponLines,
      },
    ).then((response) {
      orderModel = OrderModel.fromJson(response.data);
      emit(CreateOrderSuccessState());
    }).catchError((error) {
      print(error.response);
      emit(CreateOrderErrorState());
    });
    try {

    } catch (e) {
      print(e);
      emit(CreateOrderErrorState());
    }
  }

  // void payWithTamara(){
  //   emit(PayWithTamaraLoadingState());
  // }

  Future<void> payWithPayMob() async {
    emit(PayWithPayMobLoadingState());

    try {
      /// 1️⃣ Build items from cart
      final items = cart.map((item) {
        final price = double.tryParse(item.price) ?? 0;
        final amountCents = (price).round();

        return {
          "name": item.name,
          "amount": amountCents,
          "description": "",
          "quantity": item.quantity,
        };
      }).toList();

      /// 2️⃣ Calculate total amount in cents
      final totalAmountCents = cart.fold<int>(
        0,
            (sum, item) {
          final price = double.tryParse(item.price) ?? 0;
          return sum + ((price * item.quantity)).round();
        },
      );
      final secretKey = dotenv.env['PAYMOB_SECRET_KEY'];
      final response = await DioHelper.postData(
        url: ApiConstants.paymobUrl,
        headers: {
          "Authorization": "Bearer ${secretKey}",
          "Content-Type": "application/json",
        },
        data: {
          "amount": totalAmountCents,
          "currency": "SAR",
          "payment_methods": [15204],

          "items": items,

          "billing_data": {
            "apartment": "",
            "first_name": cartModel!.shippingAddress.firstName,
            "last_name": cartModel!.shippingAddress.lastName,
            "street":
            "${cartModel!.shippingAddress.address1} ${cartModel!.shippingAddress.address2}",
            "building": "",
            "phone_number": cartModel!.shippingAddress.phone,
            "city": cartModel!.shippingAddress.city,
            "country": cartModel!.shippingAddress.country,
            "email": cartModel!.shippingAddress.email,
            "floor": "",
            "state": cartModel!.shippingAddress.state,
          },

          "extras": {
            "ee": 22,
          },

          "special_reference":
          "order_${DateTime.now().millisecondsSinceEpoch}",

          "notification_url":
          "https://webhook.site/47822533-3652-46af-bfaf-20fe1f3469d9",
          "redirection_url":
          "https://webhook.site/47822533-3652-46af-bfaf-20fe1f3469d9",
        },
      );

      /// 3️⃣ Extract iframe URL
      final paymentKey = response.data['payment_keys'][0]['key'];
      final iframeUrl = "https://ksa.paymob.com/api/acceptance/iframes/10060?payment_token=$paymentKey";
      emit(PayWithPayMobSuccessState(iframeUrl));
    } catch (e) {
      print("❌ Paymob error: $e");
      emit(PayWithPayMobErrorState());
    }
  }

  void updateOrder({
    String? status,
    bool? paid,
    bool? clearCart
})
  {
    emit(UpdateOrderLoadingState());
    DioHelper.postData(
        url: "${ApiConstants.getOrdersUrl}/${orderModel!.id}",
        queryParams: {
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
        data: {
          if(status!=null)"status": status,
          if(paid!=null) "set_paid": false,
        }
    ).then((value) {
      emit(UpdateOrderSuccessState());
      if(clearCart == true){
        clearCartAfterOrder();
      }
    }).catchError((error){
      print(error);
      emit(UpdateOrderErrorState());
    });
  }

  void clearCartAfterOrder() async {
    // 1️⃣ Clear in-memory data
    cart.clear();
    cartModel = null;
    orderModel = null;

    // 2️⃣ Clear cached data
    await CacheHelper.deleteData(key: "CACHED_CART");
    await CacheHelper.deleteData(key: "CACHED_CART_MODEL");
    await CacheHelper.deleteData(key: "CART_NONCE");

    // 3️⃣ Reset checkout selections
    selectedPaymentGateway = "";
    couponController.clear();
    clearCart();
    // 4️⃣ Notify UI
    emit(CartClearedState());

  }

  void clearCart({
    bool? notRetriable
})async
  {
    final nonce = await CacheHelper.getData(key: "CART_NONCE");
    DioHelper.deleteData(
      url: ApiConstants.updateCartUrl,
      token: SessionManager().currentUser!.token,
      queryParams: {
        'consumer_key': AppConstants.consumerKey,
        'consumer_secret': AppConstants.consumerSecret,
      },
      headers: {
        "Nonce": nonce.toString(),
        "nonce": nonce.toString(),
      },
    ).then((onValue){

    }).catchError((onError)async{
      if(notRetriable !=true){
        await refreshNonce();
        clearCart(notRetriable: true);
      }
    });
  }

  String normalizeCountry(String country) {
    if (country == "المملكة العربية السعودية" ||
        country == "Saudi Arabia" ||
        country == "SA") {
      return "SA";
    }
    return country;
  }

  Future<void> startTamaraPayment(BuildContext context) async {
    mainProcess = true;
    emit(PayWithTamaraLoadingState());
    try {
      // final order = orderModel!;
      final cart = cartModel!;

      final authToken = dotenv.env['TAMARA_AUTH_TOKEN']??"";
      final notificationToken = dotenv.env['NOTIFICATION_TOKEN']??"";
      final tamaraPublicKey = dotenv.env['TAMARA_PUBLIC_KEY']??"";
      /// 1️⃣ INIT SDK
      TamaraSdk.initSdk(
        authToken,
        AppConstants.tamaraApiUrl,
        "",
        tamaraPublicKey,
        notificationToken,
        false,
      );

      /// 2️⃣ CREATE ORDER
      final orderId = DateTime.now().millisecondsSinceEpoch;

      TamaraSdk.createOrder(
        orderId.toString(),
        "Lavanda Order #$orderId",
      );

      /// 3️⃣ CUSTOMER INFO
      TamaraSdk.setCustomerInfo(
        cart.billingAddress.firstName,
        cart.billingAddress.lastName,
        cart.billingAddress.phone,
        cart.billingAddress.email,
        true,
      );

      /// 4️⃣ ITEMS
      for (final item in cart.items) {
        TamaraSdk.addItem(
          item.name,
          item.id.toString(),
          item.id.toString(),
          "PHYSICAL",
          double.parse(divideBy100(item.price)),
          // 1,
          double.parse(divideBy100(item.totals.lineTotalTax)),
          0,
          item.quantity,
        );
      }

      print({
        cart.shippingAddress.firstName,
        cart.shippingAddress.lastName,
        cart.shippingAddress.phone.replaceAll("+", ""),
        cart.shippingAddress.address1,
        cart.shippingAddress.address2.isEmpty
            ? cart.shippingAddress.city
            : cart.shippingAddress.address2,
        normalizeCountry(cart.shippingAddress.country),
        cart.shippingAddress.state.isEmpty
            ? cart.shippingAddress.city
            : cart.shippingAddress.state,
        cart.shippingAddress.city,
      });
      /// 5️⃣ SHIPPING
      TamaraSdk.setShippingAddress(
        cart.shippingAddress.firstName,
        cart.shippingAddress.lastName,
        cart.shippingAddress.phone.replaceAll("+", ""),
        cart.shippingAddress.address1,
        cart.shippingAddress.address2.isEmpty
            ? cart.shippingAddress.city
            : cart.shippingAddress.address2,
        normalizeCountry(cart.shippingAddress.country),
        cart.shippingAddress.state.isEmpty
            ? cart.shippingAddress.city
            : cart.shippingAddress.state,
        cart.shippingAddress.city,
        );
      TamaraSdk.setBillingAddress(
        cart.billingAddress.firstName,
        cart.billingAddress.lastName,
        cart.billingAddress.phone.replaceAll("+", ""),
        cart.billingAddress.address1,
        cart.billingAddress.address2.isEmpty
            ? cart.billingAddress.city
            : cart.billingAddress.address2,
        normalizeCountry(cart.billingAddress.country),
        cart.billingAddress.state.isEmpty
            ? cart.billingAddress.city
            : cart.billingAddress.state,
        cart.billingAddress.city,
      );

      /// 6️⃣ AMOUNTS
      TamaraSdk.setShippingAmount(
        double.parse(divideBy100(cart.totals.totalShipping)),
      );

      TamaraSdk.setLocale("en");

      /// 7️⃣ OPEN CHECKOUT
      final String tamaraOrderDetails = await TamaraSdk.paymentOrder();

      final Map<String, dynamic> tamaraData =
      jsonDecode(tamaraOrderDetails);
      print(tamaraData);
      print(tamaraData['order_id']);

      /// 8️⃣ CHECK STATUS AFTER CLOSE
      await _checkTamaraResult(context, tamaraData['order_id'],tamaraData['checkout_url']);

    } catch (e) {
      AppToast.show(message: "error_payment".tr(), isError: true);
      mainProcess = false;
      emit(PayWithTamaraErrorState());
      print(e);
    }
  }

  Future<void> _checkTamaraResult(
      BuildContext context,
      String orderId,
      String url
      ) async
  {
    final result = await TamaraSdk.getOrderDetail(orderId);
    final data = jsonDecode(result);

    final status = data['status'];
    print(status);

    if (status == 'approved' || status == 'authorised' || status == "new") {
      // _handleTamaraSuccess(context);
      mainProcess = false;
      emit(PayWithTamaraSuccessState(url));
    } else {
      emit(PayWithTamaraErrorState());
      // _handleTamaraFailure(context);
    }
  }

  void _handleTamaraSuccess(BuildContext context) {
    ProfileCubit.get(context).initOrdersPaging();
    ProfileCubit.get(context).ordersPagingController.refresh();

    context.go(
      "/success-order",
      extra: {
        "orderStatus": "processing",
        "orderId": orderModel!.id.toString(),
        "successPayment": true,
      },
    );

    clearCartAfterOrder();
  }

  void _handleTamaraFailure(BuildContext context) {
    AppToast.show(message: "error_payment".tr(), isError: true);

    context.go(
      "/success-order",
      extra: {
        "orderStatus": "pending",
        "orderId": orderModel!.id.toString(),
        "successPayment": false,
      },
    );
  }

  void paidOrder({
    required String orderId,
  }){
    emit(UpdateOrderLoadingState());
    mainProcess = true;
    DioHelper.postData(
        url: "${ApiConstants.getOrdersUrl}/$orderId",
        queryParams: {
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
        data: {
          "status": "processing",
          "set_paid": true,
        }
    ).then((value) {
      orderModel!.status = "processing";
      mainProcess  = false;
      emit(UpdateOrderSuccessState());
      clearCartAfterOrder();
    }).catchError((error){
      print(error);
      emit(UpdateOrderErrorState());
    });
  }



  @override
  Future<void> close() {
    couponController.dispose();
    countrySearchController.dispose();
    stateSearchController.dispose();
    return super.close();
  }


}
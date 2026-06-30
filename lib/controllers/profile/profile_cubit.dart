import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:lavanda/constants/api_constants.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/controllers/profile/profile_states.dart';
import 'package:lavanda/services/network/dio_helper.dart';
import 'package:tamara_flutter_sdk/tamara_sdk.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constants/app_const.dart';
import '../../models/order_model.dart';
import '../../models/product_model.dart';
import '../../models/user_model.dart';
import '../../services/session_manager.dart';
import '../../services/storage/cache_helper.dart';
import '../../util/app_toast.dart';
import '../../util/util.dart';

class ProfileCubit extends Cubit<ProfileStates> {
  ProfileCubit() : super(ProfileInitialState());

  static ProfileCubit get(context) => BlocProvider.of(context);

  final GlobalKey<FormState> editProfileFormKey = GlobalKey<FormState>();

  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  void initProfile() {
    final user = SessionManager().currentUser;
    if (user == null) return;

    firstNameController.text = user.firstName ?? '';
    lastNameController.text = user.lastName ?? '';
    emailController.text = user.email ?? '';
  }

  void updateProfile(){
    emit(EditProfileLoadingState());
    DioHelper.postData(
        url: "${ApiConstants.editCustomerUrl}/${SessionManager().currentUser!.id}",
        data: {
          "first_name": firstNameController.text,
          "last_name": lastNameController.text,
        },
      queryParams: {
          "consumer_key": AppConstants.consumerKey,
          "consumer_secret": AppConstants.consumerSecret,
      }
    ).then((value) {
      final fullUser =
      UserModel.fromCustomerJson(value.data, SessionManager().currentUser!.token);
      SessionManager().setUser(fullUser);
      emit(EditProfileSuccessState());
    }).catchError((error) {
      print(error);
      emit(EditProfileErrorState());
    });
  }


  /// my orders screen
  static const int _pageSize = 10;

  final PagingController<int, OrderModel> ordersPagingController =
  PagingController(firstPageKey: 1);

  void initOrdersPaging() {
    ordersPagingController.addPageRequestListener((pageKey) {
      getOrders(page: pageKey);
    });
  }
  List<OrderModel> orders = [];

  Future<void> getOrders({
    required int page,
  }) async
  {
    try {
      // ✅ Reset on refresh / first page
      if (page == 1) {
        orders.clear();
      }

      final response = await DioHelper.getData(
        url: ApiConstants.getOrdersUrl,
        queryParams: {
          'customer': SessionManager().currentUser!.id,
          'page': page,
          'per_page': _pageSize,
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
      );

      final List<OrderModel> fetchedItems =
      (response.data as List)
          .map((e) => OrderModel.fromJson(e))
          .toList();

      // ✅ Remove duplicates by ID
      final existingIds = orders.map((e) => e.id).toSet();

      final newItems = fetchedItems
          .where((e) => !existingIds.contains(e.id))
          .toList();

      orders.addAll(newItems);

      final isLastPage = fetchedItems.length < _pageSize;

      if (isLastPage) {
        ordersPagingController.appendLastPage(newItems);
      } else {
        ordersPagingController.appendPage(newItems, page + 1);
      }

      emit(GetOrdersSuccessState());
    } catch (e) {
      ordersPagingController.error = e;
      emit(GetOrdersErrorState());
    }
  }

  OrderModel? orderDetails;
  Future<void> getOrderDetails({
    required String orderId,
})async{
    emit(GetOrderDetailsLoadingState());
    DioHelper.getData(url: "${ApiConstants.getOrdersUrl}/$orderId",
    queryParams: {
      'consumer_key': AppConstants.consumerKey,
      'consumer_secret': AppConstants.consumerSecret,
    }
    ).then((onValue){
      orderDetails = OrderModel.fromJson(onValue.data);
      emit(GetOrderDetailsSuccessState());
    }).catchError((onError){
      emit(GetOrderDetailsErrorState());
    });
  }

  void updateOrder({
    required String orderId,
    required int? index,
  }){
    emit(UpdateOrderLoadingState());
    DioHelper.postData(
        url: "${ApiConstants.getOrdersUrl}/$orderId",
        queryParams: {
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
        data: {
          "status": "processing",
        }
    ).then((value) {
      if(index != null) {
        orders[index].status = "processing";
      }
      mainProcess  = false;
      emit(UpdateOrderSuccessState());
    }).catchError((error){
      print(error);
      emit(UpdateOrderErrorState());
    });
  }

  Future<void> payWithPayMob({
    required int index
}) async
  {
    emit(PayWithPayMobLoadingState());

    try {
      /// 1️⃣ Build items from cart
      final items = orders[index].items.map((item) {
        final price = double.tryParse(item.price) ?? 0;
        final amountCents = (price * 100).round();

        return {
          "name": item.name,
          "amount": amountCents,
          "description": "",
          "quantity": item.quantity,
        };
      }).toList();

      /// 2️⃣ Calculate total amount in cents
      final totalAmountCents = orders[index].items.fold<int>(
        0,
            (sum, item) {
          final price = double.tryParse(item.price) ?? 0;
          return sum + ((price * item.quantity)*100).round();
        },
      );
      final firstName = SessionManager().currentUser!.firstName.isEmpty?SessionManager().currentUser!.username:SessionManager().currentUser!.firstName;
      final lastName = SessionManager().currentUser!.lastName.isEmpty?SessionManager().currentUser!.username:SessionManager().currentUser!.lastName;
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
            "first_name": firstName,
            "last_name": lastName,
            "street": "",
            "building": "",
            "phone_number": "0",
            "city": "",
            "country": "",
            "email": SessionManager().currentUser!.email,
            "floor": "",
            "state": "",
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
      mainProcess = false;
      emit(PayWithPayMobErrorState());
    }
  }


  void cancelOrder({
    required String orderId,
    required int index,
})
  {
    emit(CancelOrderLoadingState());
    DioHelper.postData(
        url: "${ApiConstants.getOrdersUrl}/$orderId",
      queryParams: {
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
      },
      data: {
        "status": "cancelled",
      }
    ).then((value) {
      orders[index].status = "cancelled";
      emit(CancelOrderSuccessState());
    }).catchError((error){
      print(error);
      emit(CancelOrderErrorState());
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

  Future<void> startTamaraPayment(BuildContext context,int index) async {
    mainProcess = true;
    emit(PayWithTamaraLoadingState());
    try {
      /// 1️⃣ Build items from cart
      final List<Map<String,dynamic>> items = orders[index].items.map((item) {
        final price = double.tryParse(item.price) ?? 0;
        final amountCents = (price * 100).round();

        return {
          "name": item.name,
          'id' :item.id.toString(),
          // 'tax' : item.total,
          "amount": amountCents,
          "description": "",
          "quantity": item.quantity,
        };
      }).toList();

      /// 2️⃣ Calculate total amount in cents
      final totalAmountCents = orders[index].items.fold<double>(
        0,
            (sum, item) {
          final price = double.tryParse(item.price) ?? 0;
          return sum + ((price * item.quantity)*100);
        },
      );
      // final order = orderModel!;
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
        orderDetails!.shipping.firstName,
        orderDetails!.shipping.lastName,
        "561666795",
        SessionManager().currentUser!.email,
        true,
      );

      /// 4️⃣ ITEMS
      for (final item in items) {
        TamaraSdk.addItem(
          item['name'],
          item['id'],
          item['id'],
          "PHYSICAL",
          // double.parse(divideBy100(item.price)),
          totalAmountCents,
          0,
          0,
          item['quantity'],
        );
      }

      /// 5️⃣ SHIPPING
      TamaraSdk.setShippingAddress(
        orderDetails!.shipping.firstName,
        orderDetails!.shipping.lastName,
        orderDetails!.shipping.phone.replaceAll("+", ""),
        orderDetails!.shipping.address1,
        orderDetails!.shipping.address2.isEmpty
            ? orderDetails!.shipping.city
            : orderDetails!.shipping.address2,
        normalizeCountry(orderDetails!.shipping.country),
        orderDetails!.shipping.state.isEmpty
            ? orderDetails!.shipping.city
            : orderDetails!.shipping.state,
        orderDetails!.shipping.city,
      );
      TamaraSdk.setBillingAddress(
        orderDetails!.billing.firstName,
        orderDetails!.billing.lastName,
        orderDetails!.billing.phone.replaceAll("+", ""),
        orderDetails!.billing.address1,
        orderDetails!.billing.address2.isEmpty
            ? orderDetails!.billing.city
            : orderDetails!.billing.address2,
        normalizeCountry(orderDetails!.billing.country),
        orderDetails!.billing.state.isEmpty
            ? orderDetails!.billing.city
            : orderDetails!.billing.state,
        orderDetails!.billing.city,
      );

      /// 6️⃣ AMOUNTS
      TamaraSdk.setShippingAmount(
        double.parse(divideBy100("0")),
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

/// pay for order
  /// if the transaction is success update the order status to processing
  bool isBack = false;
  bool mainProcess = false;
  void changeBack(bool value) {
    isBack = value;
    emit(ChangeBackState());
  }
  void changeMainProcess(bool value) {
    mainProcess = value;
    emit(ChangeMainProcessState());
  }

  String selectedPaymentGateway = "";
  void selectPaymentGateway(String id) {
    selectedPaymentGateway = id;
    emit(SelectPaymentGatewayState());
  }

  final String favProducts = 'CACHED_FAV_PRODUCTS';
  List<ProductModel> favouriteProducts = [];
  Future<void> loadFavourites() async {
    final cached =
    await CacheHelper.getData(key: favProducts);

    if (cached is List) {
      favouriteProducts = cached
          .map((e) => ProductModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }
    emit(ProfileFavLoadedState());
  }

  bool isFavourite(int productId) {
    return favouriteProducts.any((p) => p.id == productId);
  }

  Future<void> toggleFavourite(ProductModel product,context) async {
    final index =
    favouriteProducts.indexWhere((p) => p.id == product.id);

    if (index != -1) {
      favouriteProducts.removeAt(index);
    } else {
      favouriteProducts.add(product);
    }

    await CacheHelper.saveData(
      key: favProducts,
      value: favouriteProducts.map((e) => e.toJson()).toList(),
    );
    ProfileCubit.get(context).loadFavourites();
    HomeCubit.get(context).loadFavourites();
    emit(ProfileFavUpdatedState());
  }

  ///contact us screen
  Future<void> openEmail(String email) async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: email,
    );

    final canOpen = await canLaunchUrl(uri);

    if (!canOpen) {
      debugPrint('❌ No email app available');
      return; // ⛔ DO NOT throw
    }

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future<void> openPhone(String phone) async {
    final cleanPhone = phone.replaceAll(RegExp(r'\s+'), '');

    final Uri uri = Uri(
      scheme: 'tel',
      path: cleanPhone,
    );

    final canOpen = await canLaunchUrl(uri);

    if (!canOpen) {
      debugPrint('❌ No dialer available');
      return; // ⛔ DO NOT throw
    }

    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  Future requestReview() async {

    final InAppReview inAppReview = InAppReview.instance;

    if (await inAppReview.isAvailable()) {
      inAppReview.requestReview();
    }
  }

  /// feedback screen
  double rateBarValue = 5.0;
  final GlobalKey<FormState> feedbackFormKey = GlobalKey<FormState>();
  final TextEditingController textController = TextEditingController();

  void updateRating(double value) {
    rateBarValue = value;
    emit(UpdateRatingState());
  }
  
  /// delete account
  void deleteAccount(){
    emit(DeleteAccountLoadingState());
    DioHelper.deleteData(
        url: "${ApiConstants.deleteCustomerUrl}/${SessionManager().currentUser!.id}",
      queryParams: {
        'consumer_key': AppConstants.consumerKey,
        'consumer_secret': AppConstants.consumerSecret,
        "force" : "true",
      }
    ).then((onValue){
      SessionManager().clearSession();
      CacheHelper.deleteData(key: favProducts);
      CacheHelper.deleteData(key: "CACHED_CART");
      CacheHelper.deleteData(key: "CACHED_CART_MODEL");
      emit(DeleteAccountSuccessState());
    }).catchError((onError){
      emit(DeleteAccountErrorState());
    });
  }

  void logout(){
    emit(LogoutLoadingState());
    DioHelper.postData(
      url: "${ApiConstants.logoutCustomerUrl}/${SessionManager().currentUser!.id}",
      queryParams: {
        'consumer_key': AppConstants.consumerKey,
        'consumer_secret': AppConstants.consumerSecret,
        "force" : "true",
      }
    ).then((onValue){
      SessionManager().clearSession();
      CacheHelper.deleteData(key: favProducts);
      CacheHelper.deleteData(key: "CACHED_CART");
      CacheHelper.deleteData(key: "CACHED_CART_MODEL");
      emit(LogoutSuccessState());
      }).catchError((onError){
        print(onError);
      emit(LogoutErrorState());
    });
  }

  @override
  Future<void> close() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    ordersPagingController.dispose();
    return super.close();
  }
}

import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/api_constants.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/product/product_states.dart';
import 'package:lavanda/models/product_model.dart';
import 'package:lavanda/services/network/dio_helper.dart';
import 'package:lavanda/services/session_manager.dart';

import '../../models/cart_model.dart';
import '../../models/product_review_model.dart';
import '../../services/storage/cache_helper.dart';
import '../home/home_cubit.dart';
import '../profile/profile_cubit.dart';

class ProductCubit extends Cubit<ProductStates>{
  ProductCubit() : super(ProductInitialState());
  static ProductCubit get(context) => BlocProvider.of(context);

  int dataTapIndex = 0;
  void changeDataTapIndex(int index) {
    dataTapIndex = index;
    emit(ChangeProductDataIndex());
  }

  int pageViewIndex = 0;
  void changePageViewIndex(int index) {
    pageViewIndex = index;
    emit(ChangeProductPageViewIndex());
  }

  int selectedQuantity = 1;
  void increaseSelectedQuantity() {
    selectedQuantity++;
    emit(ChangeProductSelectedQuantity());
  }
  void decreaseSelectedQuantity() {
    if (selectedQuantity > 1) {
      selectedQuantity--;
    }
    emit(ChangeProductSelectedQuantity());
  }



  List<ProductReview> reviews = [];
  void getReviews({
    required int productId
})
  {
    reviews.clear();
    if (loadReviewsFromCache(productId)) {
      print("Loaded reviews from cache");
      emit(GetReviewsSuccessState());
      return;
    }
    emit(GetReviewsLoadingState());
    DioHelper.getData(
        url: "${ApiConstants.getProductsReviewsUrl}?product=$productId&order=desc",
    queryParams: {
      'consumer_key': AppConstants.consumerKey,
      'consumer_secret': AppConstants.consumerSecret,
    }
    ).then((onValue){
      final reviewsData= (onValue.data as List)
          .map((e) => ProductReview.fromJson(e))
          .toList();
      reviews = reviewsData;
      if (reviews.isNotEmpty) {
        saveReviewsToCache(reviews, productId);
      }
      emit(GetReviewsSuccessState());
    }).catchError((onError){
      print(onError);
      emit(GetReviewsErrorState());
    });
  }

  void saveReviewsToCache(List<ProductReview> review, int productId) {
    cachedProductData.putIfAbsent(productId, () => {});
    cachedProductData[productId]!['reviews'] =
    List<ProductReview>.from(review);
  }
  bool loadReviewsFromCache(int productId) {
    final cached = cachedProductData[productId]?['reviews'];
    if (cached != null&&cached.isNotEmpty) {
      reviews = List<ProductReview>.from(cached);
      return true;
    }
    return false;
  }
  

  List<ProductModel> upSellProducts = [];

  List<ProductModel> relatedProducts = [];

  void getRelatedProducts({required ProductModel product}) {
    final int productId = product.id;

    if (loadRelatedFromCache(productId)) {
      print("Loaded related from cache");
      emit(GetRelatedProductsSuccessState());
      return;
    }

    relatedProducts.clear();
    emit(GetRelatedProductsLoadingState());

    DioHelper.getData(
      url: "${ApiConstants.getProductDetailsUrl}/$productId",
      queryParams: {
        'consumer_key': AppConstants.consumerKey,
        'consumer_secret': AppConstants.consumerSecret,
      },
    ).then((onValue) {
      // print(onValue.data);

      final related = (onValue.data['related'] as List? ?? [])
          .map((e) => ProductModel.fromJson(e))
          .toList();

      final upsells = (onValue.data['upsells'] as List? ?? [])
          .map((e) => ProductModel.fromJson(e))
          .toList();

      relatedProducts = related;
      upSellProducts = upsells;

      if (related.isNotEmpty) {
        saveRelatedToCache(related, productId);
      }
      if (upsells.isNotEmpty) {
        saveUpsellToCache(upsells, productId);
      }

      emit(GetRelatedProductsSuccessState());
    }).catchError((error) {
      print(error);
      emit(GetRelatedProductsErrorState());
    });
  }


  Map cachedProductData = {};
  bool loadRelatedFromCache(int productId) {
    final cached = cachedProductData[productId]?['relatedProducts'];
    if (cached != null&&cached.isNotEmpty) {
      relatedProducts = List<ProductModel>.from(cached);
      return true;
    }
    return false;
  }
  void saveRelatedToCache(List<ProductModel> products, int productId) {
    cachedProductData.putIfAbsent(productId, () => {});
    cachedProductData[productId]!['relatedProducts'] =
    List<ProductModel>.from(products);
  }

  bool loadUpsellFromCache(int productId) {
    final cached = cachedProductData[productId]?['upSellProducts'];
    if (cached != null&&cached.isNotEmpty) {
      upSellProducts = List<ProductModel>.from(cached);
      return true;
    }
    return false;
  }

  void saveUpsellToCache(List<ProductModel> products, int productId) {
    cachedProductData.putIfAbsent(productId, () => {});
    cachedProductData[productId]!['upSellProducts'] =
    List<ProductModel>.from(products);
  }


  List<CartItem> cart = [];
  bool isAdding= false;

  Future<void> addToCart({
    required int id,
    required String quantity,
    required List<String> variation,
    required BuildContext context
  }) async {
    try {
      emit(AddToCartLoadingState());
      isAdding = true;

      // STEP 1 — Get nonce (cached or fresh)
      var nonce = await CacheHelper.getData(key: "CART_NONCE");

      if (nonce == null) {
        final cartResponse = await DioHelper.getData(
          url: ApiConstants.getCartUrl,
          token: SessionManager().currentUser!.token,
        );

        nonce =
            cartResponse.headers.value('nonce') ??
                cartResponse.headers.value('Nonce') ??
                cartResponse.headers.value('x-wc-store-api-nonce');

        if (nonce != null) {
          await CacheHelper.saveData(key: "CART_NONCE", value: nonce);
        }
      }

      if (nonce == null) throw Exception("Nonce missing");

      // STEP 2 — Add item
      await DioHelper.postData(
        url: ApiConstants.addToCartUrl,
        token: SessionManager().currentUser!.token,
        headers: {"Nonce": nonce},
        data: {
          "id": id,
          "quantity": quantity,
          "variation": variation,
        },
      );

      // STEP 3 — Refresh cart
      final updatedCartResponse = await DioHelper.getData(
        url: ApiConstants.getCartUrl,
        token: SessionManager().currentUser!.token,
      );

      // 🔥 Always save new nonce
      final newNonce =
          updatedCartResponse.headers.value('nonce') ??
              updatedCartResponse.headers.value('Nonce') ??
              updatedCartResponse.headers.value('x-wc-store-api-nonce');

      if (newNonce != null) {
        await CacheHelper.saveData(key: "CART_NONCE", value: newNonce);
      }

      CartCubit.get(context).updateCartFromAddToCart(List<CartItem>.from(
        CartModel.fromJson(updatedCartResponse.data).items,
      ), CartModel.fromJson(updatedCartResponse.data));
      // print(updatedCartResponse.data);


      // 🔥 Correct cart assignment
      cart = List<CartItem>.from(
        CartModel.fromJson(updatedCartResponse.data).items,
      );

      isAdding = false;
      emit(AddToCartSuccessState());

    } catch (e) {
      print(e);
      isAdding = false;
      emit(AddToCartErrorState());
    }
  }

  void loadCartOnStart() async {
    final data = await CacheHelper.getData(key: "CACHED_CART");
    if (data != null && data is List) {
      cart = data.map((e) => CartItem.fromJson(e)).toList();
      emit(GetCartSuccessState());
    }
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
    emit(ProductFavLoadedState());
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
    emit(ProductFavUpdatedState());
  }

}
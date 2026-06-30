import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/api_constants.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/controllers/home/home_states.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/models/product_model.dart';
import 'package:lavanda/services/network/dio_helper.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:lavanda/views/cart/cart_screen.dart';
import 'package:lavanda/views/category/category_screen.dart';
import 'package:lavanda/views/home/home_screen.dart';
import 'package:lavanda/views/profile/profile_screen.dart';
import '../../models/banners_model.dart';
import '../../models/category_model.dart';
import '../../models/section_model.dart';
import '../../services/storage/cache_helper.dart';

enum SortType { newest, popularity, rating, priceLow, priceHigh }
enum ProductSource {
  trending,
  sale,
  popular,
  latest,
  allSections,
}

class HomeCubit extends Cubit<HomeStates>{
  HomeCubit() : super(HomeInitialState());
  static HomeCubit get(context) => BlocProvider.of(context);
  int selectedNavBarIndex = 0;
  List<Widget> screens = [
    HomeScreen(),
    CategoryScreen(),
    CartScreen(),
    ProfileScreen(),
  ];
  void changeNavBarIndex(int index) {
    selectedNavBarIndex = index;
    emit(ChangeNavBarIndexState());
  }


  Future<void> loadHome() async {
    getBanners();
    getCategories();
    getTrendingProducts();
    getSaleProducts();
    getAllSectionsProducts();
    getPopularProducts();
    getLatestProducts();
  }

  List<BannerModel> banners = [];
  Future<void> getBanners()async {
    emit(GetBannersLoadingState());
    DioHelper.postData(
      url: ApiConstants.getBannersUrl,
      data: {},
    ).then((response) {
      final result = BannersResponse.fromJson(response.data);
      banners = result.banners;
      emit(GetBannersSuccessState());
    }).catchError((error) {
      emit(GetBannersErrorState());
    });
  }

  CarouselSliderController carouselController = CarouselSliderController();
  int currentBannerIndex = 0;

  void changeBannerIndex(int index) {
    currentBannerIndex =banners.isEmpty?0: index % banners.length;
    emit(ChangeBannerIndexState());
  }

  List<CategoryModel> categories = [];
  Future<void> getCategories() async{
    emit(GetCategoriesLoadingState());

    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;

    DioHelper.getData(
      url: ApiConstants.getCategoriesUrl,
      queryParams: {
        'consumer_key': consumerKey,
        'consumer_secret': consumerSecret,
        'include': '82,155,197,125,96,98,72,76,135,69,290',
        'per_page': 100,
      },
    ).then((response) {

      categories = (response.data as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList();

      emit(GetCategoriesSuccessState());

    }).catchError((error) {
      emit(GetCategoriesErrorState());
    });
  }

  List<ProductModel> trendingProducts = [];
  List<ProductModel> filteredTrendingProducts = [];
  Future<void> getTrendingProducts()async{
    emit(GetTrendingProductsLoadingState());
    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;
    DioHelper.getData(url: "${ApiConstants.getTrendingProductsUrl}&page=1&",/// &${filter}
    queryParams: {
      'consumer_key': consumerKey,
      'consumer_secret': consumerSecret,
    }
    ).then((onValue){
      trendingProducts = (onValue.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
      filteredTrendingProducts = List.from(trendingProducts);
      emit(GetTrendingProductsSuccessState());
    }).catchError((error){
      print(error.response);
      emit(GetTrendingProductsErrorState());
    });
  }


  void printFullText(String text) {
    const chunkSize = 800;
    for (int i = 0; i < text.length; i += chunkSize) {
      debugPrint(text.substring(
        i,
        i + chunkSize > text.length ? text.length : i + chunkSize,
      ));
    }
  }


  List<ProductModel> saleProducts = [];
  List<ProductModel> filteredSaleProducts = [];
  Future<void> getSaleProducts()async{
    emit(GetSaleProductsLoadingState());
    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;
    DioHelper.getData(url: "${ApiConstants.getSaleProductsUrl}&page=1&",/// &${filter}
        queryParams: {
          'consumer_key': consumerKey,
          'consumer_secret': consumerSecret,
        }
    ).then((onValue){
      saleProducts = (onValue.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
      filteredSaleProducts = List.from(saleProducts);
      emit(GetSaleProductsSuccessState());
    }).catchError((error){
      // print(error);
      emit(GetSaleProductsErrorState());
    });
  }

  List<ProductModel> allSectionsProducts = [];
  List<ProductModel> filteredAllSectionsProducts = [];
  Future<void> getAllSectionsProducts() async {
    emit(GetAllSectionsProductsLoadingState());

    try {
      const int categoryId = 290;
      /// 2️⃣ GET PRODUCTS OF CATEGORY 15
      final prodRes = await DioHelper.getData(
        url: ApiConstants.getCategoryProductsUrl,
        queryParams: {
          'category': categoryId,
          'per_page': 10,
          // 'status': 'publish',
          // "search" : "sknme",
          // "post_type" : "product",
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
      );

      final products = (prodRes.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();

      /// 3️⃣ CLEAR OLD DATA
      allSectionsProducts.clear();

      /// 4️⃣ SAVE PRODUCTS
      allSectionsProducts.addAll(products);
      filteredAllSectionsProducts = List.from(allSectionsProducts);
      print(filteredAllSectionsProducts);
      emit(GetAllSectionsProductsSuccessState());
    } catch (e) {
      print(e);
      emit(GetAllSectionsProductsErrorState());
    }
  }

  List<ProductModel> popularProducts = [];
  List<ProductModel> filteredPopularProducts = [];
  void getPopularProducts(){
    emit(GetPopularProductsLoadingState());
    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;
    DioHelper.getData(
        url:"${ApiConstants.getPopularProductsUrl}&page=1&", /// &${filter}
        queryParams: {
          'consumer_key': consumerKey,
          'consumer_secret': consumerSecret,
        }
    ).then((onValue){
      // print(onValue);
      popularProducts = (onValue.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
      filteredPopularProducts = List.from(popularProducts);
      emit(GetPopularProductsSuccessState());
    }).catchError((onError){
      // print(onError);
      emit(GetPopularProductsErrorState());
    });
  }

  List<ProductModel> latestProducts = [];
  List<ProductModel> filteredLatestProducts = [];
  void getLatestProducts(){
    emit(GetPopularLatestLoadingState());
    final consumerKey = AppConstants.consumerKey;
    final consumerSecret = AppConstants.consumerSecret;
    DioHelper.getData(
        url:"${ApiConstants.getLatestProductsUrl}&page=1&", /// &${filter}
        queryParams: {
          'consumer_key': consumerKey,
          'consumer_secret': consumerSecret,
        }
    ).then((onValue){
      // print(onValue);
      latestProducts = (onValue.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();
      filteredLatestProducts = List.from(latestProducts);
      emit(GetPopularLatestSuccessState());
    }).catchError((onError){
      // print(onError);
      emit(GetPopularLatestErrorState());
    });
  }

  List<ProductModel> searchResults = [];
  bool isSearching = false;
  bool isSearchLoading = false;
  final TextEditingController homeSearchController = TextEditingController();

  Future<void> searchHomeProducts(String query) async {
    if (query.trim().isEmpty) {
      searchResults = [];
      isSearching = false;
      emit(HomeSearchClearedState());
      return;
    }

    isSearching = true;
    isSearchLoading = true;
    emit(HomeSearchLoadingState());

    try {
      final response = await DioHelper.getData(
        url: ApiConstants.getCategoryProductsUrl,
        queryParams: {
          'search': query,
          'per_page': 50,
          'post_type': 'product',
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
      );

      final all = (response.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();

      searchResults = all.where((p) =>
      p.name.contains(query) ||
          p.name.toLowerCase().contains(query.toLowerCase())
      ).toList();

      isSearchLoading = false;
      emit(HomeSearchSuccessState());
    } catch (e) {
      isSearchLoading = false;
      emit(HomeSearchErrorState());
    }
  }

  void clearSearch() {
    searchResults = [];
    isSearching = false;
    homeSearchController.clear();
    emit(HomeSearchClearedState());
  }

  bool isSearchingProduct = false;
  final TextEditingController productSearchController = TextEditingController();

  void toggleProductSearch() {
    isSearchingProduct = !isSearchingProduct;

    if (!isSearchingProduct) {
      productSearchController.clear();
      _filteredList = List.from(_originalList);
    }

    emit(CategorySearchModeChanged());
  }


  List<ProductModel> _originalList = [];
  List<ProductModel> _filteredList = [];

  List<ProductModel> get filteredList => _filteredList;

  void setActiveList(List<ProductModel> products, ProductSource? source) {
    _originalList = List.from(products);
    _filteredList = List.from(products);

    currentSource = source;
    currentPage = 1;
    hasMoreData = true;
    isLoadingMore = false;

    emit(ListUpdatedState());
  }


  void searchProducts(String query) {
    if (query.isEmpty) {
      _filteredList = List.from(_originalList);
    } else {
      _filteredList = _originalList
          .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    emit(ListUpdatedState());
  }


  SortType currentSort = SortType.newest;

  void sortProducts(SortType type) {
    switch (type) {
      case SortType.newest:
        _filteredList.sort((a, b) => b.id.compareTo(a.id));
        break;

      case SortType.popularity:
        _filteredList.sort((a, b) => b.totalSales.compareTo(a.totalSales));
        break;

      case SortType.rating:
        _filteredList.sort((a, b) =>
            double.parse(b.averageRating).compareTo(double.parse(a.averageRating)));
        break;

      case SortType.priceLow:
        _filteredList.sort((a, b) =>
            double.parse(a.price).compareTo(double.parse(b.price)));
        break;

      case SortType.priceHigh:
        _filteredList.sort((a, b) =>
            double.parse(b.price).compareTo(double.parse(a.price)));
        break;
    }

    emit(ListUpdatedState());
  }

  ProductSource? currentSource;

  int currentPage = 1;
  bool isLoadingMore = false;
  bool hasMoreData = true;
  Future<void> loadMoreProducts() async {
    if (isLoadingMore || !hasMoreData || currentSource == null) return;

    isLoadingMore = true;
    emit(LoadMoreProductsLoadingState());

    try {
      currentPage++;

      String url;
      Map<String, dynamic> params = {
        'page': currentPage,
        'per_page': 10,
        'consumer_key': AppConstants.consumerKey,
        'consumer_secret': AppConstants.consumerSecret,
      };

      switch (currentSource!) {
        case ProductSource.trending:
          url = ApiConstants.getTrendingProductsUrl;
          break;

        case ProductSource.sale:
          url = ApiConstants.getSaleProductsUrl;
          break;

        case ProductSource.popular:
          url = ApiConstants.getPopularProductsUrl;
          break;

        case ProductSource.latest:
          url = ApiConstants.getLatestProductsUrl;
          break;

        case ProductSource.allSections:
          url = ApiConstants.getCategoryProductsUrl;
          params['category'] = 290;
          params['status'] = 'publish';
          // params['search'] = "sknme";
          // params['post_type'] = 'product';
          break;
      }

      final response = await DioHelper.getData(url: url, queryParams: params);

      final newProducts = (response.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();

      if (newProducts.isEmpty) {
        hasMoreData = false;
      } else {
        _originalList.addAll(newProducts);
        _filteredList.addAll(newProducts);
      }

      emit(LoadMoreProductsSuccessState());
    } catch (e) {
      emit(LoadMoreProductsErrorState());
    }

    isLoadingMore = false;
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
    emit(HomeFavLoadedState());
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
    ProfileCubit.get(context).loadFavourites();
    emit(HomeFavUpdatedState());
  }

}
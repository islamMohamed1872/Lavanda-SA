import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lavanda/constants/api_constants.dart';
import 'package:lavanda/constants/app_const.dart';
import 'package:lavanda/controllers/category/category_states.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/models/category_model.dart';
import 'package:lavanda/models/product_model.dart';
import 'package:lavanda/models/sub_category_model.dart';
import 'package:lavanda/services/network/dio_helper.dart';

enum SortType { newest, popularity, rating, priceLow, priceHigh }

class CategoryCubit extends Cubit<CategoryStates> {
  CategoryCubit() : super(CategoryInitialState());

  static CategoryCubit get(context) => BlocProvider.of(context);

  // ================== DATA ==================
  List<CategoryModel> categories = [];
  List<CategoryModel> filteredCategories = [];
  List<SubCategoryModel> subCategories = [];

  /// CACHE: Parent Category → Products
  final Map<int, List<ProductModel>> _parentProductsCache = {};

  /// Currently shown products (filtered)
  List<ProductModel> _filteredProducts = [];

  List<ProductModel> get categoryProducts => _filteredProducts;

  int? parentCategoryId;
  int? selectedCategoryId;
  int? selectedCategoryIndex;

  void getCategories(context) {
    emit(GetCategoriesLoadingState());
    categories = List.from(HomeCubit.get(context).categories);
    filteredCategories = categories;
    emit(GetCategoriesSuccessState());
  }

  // ================== INIT ==================
  void initCategoryScreen(int parentId, int index, context) {
    if (categories.isEmpty) {
      categories = List.from(HomeCubit.get(context).categories);
    }

    parentCategoryId = parentId;
    selectedCategoryId = parentId;
    selectedCategoryIndex = index;

    getSubCategories(parentId);
    getParentProducts(parentId);
  }

  // ================== LOAD PARENT PRODUCTS (ONLY ONCE) ==================
  void getParentProducts(int categoryId) async {
    print(categoryId);
    if (_parentProductsCache.containsKey(categoryId)) {
      _filteredProducts = _parentProductsCache[categoryId]!;

      if (_filteredProducts.isEmpty) {
        emit(GetCategoryProductsEmptyState());
      } else {
        emit(GetCategoryProductsSuccessState());
      }
      return;
    }

    emit(GetCategoryProductsLoadingState());

    try {
      final response = await DioHelper.getData(
        url:
            "${ApiConstants.getCategoryProductsUrl}?category=$categoryId&page=1&status=publish&",
        queryParams: {
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
      );

      final products = (response.data as List)
          .map((e) => ProductModel.fromJson(e))
          .toList();

      _parentProductsCache[categoryId] = products;
      _filteredProducts = products;

      if (products.isEmpty) {
        emit(GetCategoryProductsEmptyState());
      } else {
        emit(GetCategoryProductsSuccessState());
      }
    } catch (e) {
      emit(GetCategoryProductsErrorState());
    }
  }

  // ================== LOAD SUBCATEGORIES ==================
  void getSubCategories(int parentId) async {
    emit(GetCategoryProductsSubCategoriesLoadingState());

    try {
      final response = await DioHelper.getData(
        url:
            "${ApiConstants.getCategoryProductsSubCategoriesUrl}?parent=$parentId",
        queryParams: {
          'consumer_key': AppConstants.consumerKey,
          'consumer_secret': AppConstants.consumerSecret,
        },
      );

      subCategories = (response.data as List)
          .map((e) => SubCategoryModel.fromJson(e))
          .toList();

      emit(GetCategoryProductsSubCategoriesSuccessState());
      if (_filteredProducts.isEmpty) {
        emit(GetCategoryProductsEmptyState());
      }
    } catch (e) {
      emit(GetCategoryProductsSubCategoriesErrorState());
    }
  }

  // ================== FILTER LOCALLY ==================
  void selectSubCategory(int subCategoryId) {
    selectedCategoryId = subCategoryId;

    final parentProducts = _parentProductsCache[parentCategoryId] ?? [];

    _filteredProducts = parentProducts.where((product) {
      return product.categories.any((cat) => cat.id == subCategoryId);
    }).toList();

    emit(CategorySelectionChangedState());
  }

  // ================== SHOW ALL ==================
  void showAllProducts() {
    selectedCategoryId = parentCategoryId;
    _filteredProducts = _parentProductsCache[parentCategoryId] ?? [];
    emit(CategorySelectionChangedState());
  }

  // ================== REFRESH ==================
  void refreshCategory() {
    if (parentCategoryId == null) return;

    _parentProductsCache.remove(parentCategoryId);
    getParentProducts(parentCategoryId!);
  }

  void searchCategories(String query) {
    if (query.isEmpty) {
      filteredCategories = categories;
    } else {
      filteredCategories = categories.where((cat) {
        return cat.name.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
    emit(CategorySearchState());
  }

  bool isSearching = false;
  final TextEditingController searchController = TextEditingController();

  void toggleSearch() {
    isSearching = !isSearching;

    if (!isSearching) {
      searchController.clear();
      searchCategories('');
    }

    emit(CategorySearchModeChanged());
  }

  /// products screen
  bool isSearchingProduct = false;
  final TextEditingController productSearchController = TextEditingController();

  void toggleProductSearch() {
    isSearchingProduct = !isSearchingProduct;

    if (!isSearchingProduct) {
      productSearchController.clear();
      showAllProducts(); // reset list
    }

    emit(CategorySearchModeChanged());
  }

  void searchProducts(String query) {
    if (query.isEmpty) {
      showAllProducts();
      return;
    }

    final allProducts = _parentProductsCache[parentCategoryId] ?? [];

    _filteredProducts = allProducts
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    emit(GetCategoryProductsSuccessState());
  }

  SortType currentSort = SortType.newest;

  void sortProducts(SortType type) {
    currentSort = type;

    switch (type) {
      case SortType.newest:
        _filteredProducts.sort((a, b) => b.id.compareTo(a.id));
        break;

      case SortType.popularity:
        _filteredProducts.sort((a, b) => b.totalSales.compareTo(a.totalSales));
        break;

      case SortType.rating:
        _filteredProducts.sort(
          (a, b) {
            print(b.ratingCount);
            print(a.ratingCount);
            return double.parse(
              b.averageRating,
            ).compareTo(double.parse(a.averageRating));
          },
        );
        break;

      case SortType.priceLow:
        _filteredProducts.sort(
          (a, b) => double.parse(a.price).compareTo(double.parse(b.price)),
        );
        break;

      case SortType.priceHigh:
        _filteredProducts.sort(
          (a, b) => double.parse(b.price).compareTo(double.parse(a.price)),
        );
        break;
    }

    emit(GetCategoryProductsSuccessState());
  }
}

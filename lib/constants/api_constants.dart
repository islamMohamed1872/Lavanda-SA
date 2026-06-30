import 'app_const.dart';

class ApiConstants{
  static const String baseUrl = AppConstants.baseUrl;
  static const String paymobBaseUrl = "https://ksa.paymob.com";
  static const String registerUrl = '$baseUrl/wp-json/wc/v3/customers?consumer_key=${AppConstants.consumerKey}&consumer_secret=${AppConstants.consumerSecret}';
  static const String loginUrl = '$baseUrl/wp-json/jwt-auth/v1/token?consumer_key=${AppConstants.consumerKey}&consumer_secret=${AppConstants.consumerSecret}';
  static const String getCustomerUrl = '$baseUrl/wp-json/wc/v3/customers';
  static const String editCustomerUrl = '$baseUrl/wp-json/wc/v3/customers';
  static const String getBannersUrl = '$baseUrl/wp-json/lumo-banner/v1/banners/primary';
  static const String getCategoriesUrl = '$baseUrl/wp-json/wc/v3/products/categories';
  static const String getTrendingProductsUrl = '$baseUrl/wp-json/wc/v3/products?orderby=popularity&status=publish';
  static const String getSaleProductsUrl = '$baseUrl/wp-json/wc/v3/products?on_sale=true&status=publish';
  static const String getAllSectionsProductsUrl = '$baseUrl/wp-json/lumo-banner/v1/banners/secondary';
  static const String getPopularProductsUrl = '$baseUrl/wp-json/wc/v3/products?featured=true&status=publish';
  static const String getLatestProductsUrl = '$baseUrl/wp-json/wc/v3/products?orderby=date&order=desc&status=publish';
  static const String getCategoryProductsUrl = '$baseUrl/wp-json/wc/v3/products';
  static const String getCategoryProductsSubCategoriesUrl = '$baseUrl/wp-json/wc/v3/products/categories';
  static const String getProductsByCategoryUrl = '$baseUrl/wp-json/wc/v3/products';
  static const String getProductsReviewsUrl = '$baseUrl/wp-json/wc/v3/products/reviews';
  static const String getProductDetailsUrl = '$baseUrl/wp-json/custom-api/v1/product-relations';
  static const String addToCartUrl = '$baseUrl/wp-json/wc/store/cart/items';
  static const String getCartUrl = '$baseUrl/wp-json/wc/store/cart';
  static const String updateCartUrl = '$baseUrl/wp-json/wc/store/cart/items';
  static const String getPaymentGatewayUrl = '$baseUrl/wp-json/wc/v3/payment_gateways';
  static const String getAllCountriesUrl = '$baseUrl/wp-json/wc/v3/data/countries/';
  static const String editShippingAddressUrl = '$baseUrl/wp-json/wc/v3/customers';
  static const String getCouponsUrl = '$baseUrl/wp-json/wc/v3/coupons?status=publish';
  static const String applyCouponsUrl = '$baseUrl/wp-json/wc/store/cart/apply-coupon';
  static const String removeCouponsUrl = '$baseUrl/wp-json/wc/store/cart/remove-coupon';
  static const String getOrdersUrl = '$baseUrl/wp-json/wc/v3/orders';
  static const String createOrdersUrl = '$baseUrl/wp-json/wc/v3/orders';
  static const String deleteCustomerUrl = '$baseUrl/wp-json/wc/v3/customers';
  static const String logoutCustomerUrl = '$baseUrl/wp-json/wc/v3/customers';
  static const String paymobUrl = '$paymobBaseUrl/v1/intention/';

}
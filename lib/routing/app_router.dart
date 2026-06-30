import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lavanda/services/session_manager.dart';
import 'package:lavanda/views/cart/add_address_screen.dart';
import 'package:lavanda/views/cart/all_coupons_screen.dart';
import 'package:lavanda/views/cart/cart_screen.dart';
import 'package:lavanda/views/cart/checkout_screen.dart';
import 'package:lavanda/views/cart/paymob_webview.dart';
import 'package:lavanda/views/cart/success_order_screen.dart';
import 'package:lavanda/views/cart/tamara_webview.dart';
import 'package:lavanda/views/category/category_products_screen.dart';
import 'package:lavanda/views/category/category_screen.dart';
import 'package:lavanda/views/home/components/home_expanded_component.dart';
import 'package:lavanda/views/home/home_screen.dart';
import 'package:lavanda/views/login/login_screen.dart';
import 'package:lavanda/views/product/product_details_screen.dart';
import 'package:lavanda/views/product/reviews_screen.dart';
import 'package:lavanda/views/profile/orders/pay_for_order_screen.dart';
import 'package:lavanda/views/profile/profile_section/edit_profile_screen.dart';
import 'package:lavanda/views/profile/address/my_address_screen.dart';
import 'package:lavanda/views/profile/orders/my_orders_screen.dart';
import 'package:lavanda/views/profile/profile_section/my_profile_screen.dart';
import 'package:lavanda/views/profile/orders/order_details_screen.dart';
import 'package:lavanda/views/profile/profile_screen.dart';
import 'package:lavanda/views/profile/settings/contact_us_screen.dart';
import 'package:lavanda/views/profile/settings/feedback_screen.dart';
import 'package:lavanda/views/profile/settings/settings_screen.dart';
import 'package:lavanda/views/profile/wishlist/wishlist_screen.dart';
import 'package:lavanda/views/register/register_screen.dart';
import 'package:lavanda/views/screens_holder.dart';
import 'package:lavanda/views/splash/splash_screen.dart';

import '../views/home/search_screen.dart';


class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) => _buildPage(
          state,
          SplashScreen(),
        ),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => _buildPage(
          state,
          LoginScreen(),
        ),
      ),
      GoRoute(
        path: '/register',
        pageBuilder: (context, state) => _buildPage(
          state,
          RegisterScreen(),
        ),
      ),
      GoRoute(
        path: '/screens-holder',
        pageBuilder: (context, state) => _buildPage(
          state,
          ScreensHolder(),
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => _buildPage(
          state,
          HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/categories',
        pageBuilder: (context, state) => _buildPage(
          state,
          CategoryScreen(),
        ),
      ),
      GoRoute(
        path: '/category-products',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return _buildPage(
            state,
            CategoryProductsScreen(
              // categoryId: args['id'],
              title: args['title'],
            ),
          );
        },
      ),
      GoRoute(
        path: '/home-expanded-products',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return _buildPage(
            state,
            HomeExpandedComponent(
              // categoryId: args['id'],
              title: args['title'],
            ),
          );
        },
      ),
      GoRoute(
        path: '/products-details',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return _buildPage(
            state,
            ProductDetailsScreen(
              // categoryId: args['id'],
              product: args['product'],
            ),
          );
        },
      ),
      GoRoute(
        path: '/reviews',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return _buildPage(
            state,
            ReviewsScreen(reviewsList: args['reviewsList'], averageRating:args['averageRating'],
            ),
          );
        },
      ),
      GoRoute(
        path: '/cart',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return _buildPage(
            state,
            CartScreen(isBack: args['isBack'],
            ),
          );
        },
      ),
      GoRoute(
        path: '/checkout',
        pageBuilder: (context, state) {
          // final args = state.extra as Map<String, dynamic>;
          return _buildPage(
              state,
              CheckoutScreen()
          );
        },
      ),
      GoRoute(
        path: '/address',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          return _buildPage(
              state,
              AddAddressScreen(
                  isEdit: args['isEditing'],
                  isShipping: args['isShipping'],
                  address: args['address'])
          );
        },
      ),
      GoRoute(
        path: '/coupons',
        pageBuilder: (context, state) => _buildPage(
          state,
          AllCouponsScreen(),
        ),
      ),
      GoRoute(
        path: '/profile',
        pageBuilder: (context, state) => _buildPage(
          state,
          ProfileScreen(),
        ),
      ),
      GoRoute(
        path: '/my-profile',
        pageBuilder: (context, state) => _buildPage(
          state,
          MyProfileScreen(),
        ),
      ),
      GoRoute(
        path: '/edit-profile',
        pageBuilder: (context, state) => _buildPage(
          state,
          EditProfileScreen(),
        ),
      ),
      GoRoute(
        path: '/my-address',
        pageBuilder: (context, state) => _buildPage(
          state,
          MyAddressScreen(),
        ),
      ),
      GoRoute(
        path: '/my-orders',
        pageBuilder: (context, state) => _buildPage(
          state,
          MyOrdersScreen(),
        ),
      ),
      GoRoute(
        path: '/order-details',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          final orderId = args['orderId'];
          final index = args['index'];
          return _buildPage(
            state,
            OrderDetailsScreen(orderId: orderId,index: index,),
          );
        },
      ),
      GoRoute(
        path: '/pay-for-order',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          final index = args['index'];
          return _buildPage(
            state,
            PayForOrderScreen(index: index ,),
          );
        },
      ),
      GoRoute(
        path: '/wishlist',
        pageBuilder: (context, state) {
          return _buildPage(
            state,
            WishlistScreen(),
          );
        },
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) {
          return _buildPage(
            state,
            SettingsScreen(),
          );
        },
      ),
      GoRoute(
        path: '/contact-us',
        pageBuilder: (context, state) {
          return _buildPage(
            state,
            ContactUsScreen(),
          );
        },
      ),
      GoRoute(
        path: '/feedback',
        pageBuilder: (context, state) {
          return _buildPage(
            state,
            FeedbackScreen(),
          );
        },
      ),
      GoRoute(
        path: '/success-order',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          final orderStatus = args['orderStatus'];
          final orderId = args['orderId'];
          final successPayment = args['successPayment'];
          return _buildPage(
            state,
            SuccessOrderScreen(orderStatus: orderStatus, orderId: orderId, successPayment: successPayment,),
          );
        },
      ),
      GoRoute(
        path: '/paymob-web',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          final url = args['url'];
          final isFromMyOrders = args['isFromMyOrders'];
          final orderId = args['orderId'];
          final index = args['index'];
          return _buildPage(
            state,
            PaymobWebViewScreen(url: url, isFromMyOrders: isFromMyOrders, orderId: orderId,index: index,)
          );
        },
      ),
      GoRoute(
        path: '/tamara-web',
        pageBuilder: (context, state) {
          final args = state.extra as Map<String, dynamic>;
          final url = args['url'];
          final index = args['index'];
          final orderId = args['orderId'];
          final isFromMyOrders = args['isFromMyOrders'];
          return _buildPage(
              state,
              TamaraWebViewScreen(isFromMyOrders: isFromMyOrders,url: url, index: index,orderId: orderId,)
          );
        },
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
    ],
  );

  static CustomTransitionPage _buildPage(
      GoRouterState state,
      Widget child,
      ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // 🌟 YOUR ANIMATION HERE
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: Offset(1, 0), // from right → left
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        );
      },
    );
  }
}

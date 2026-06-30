import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lavanda/constants/app_colors.dart';
import 'package:lavanda/controllers/cart/cart_cubit.dart';
import 'package:lavanda/controllers/home/home_cubit.dart';
import 'package:lavanda/controllers/login/login_cubit.dart';
import 'package:lavanda/controllers/product/product_cubit.dart';
import 'package:lavanda/controllers/profile/profile_cubit.dart';
import 'package:lavanda/controllers/register/register_cubit.dart';
import 'package:lavanda/firebase_options.dart';
import 'package:lavanda/routing/app_router.dart';
import 'package:lavanda/services/firebase_messaging_service.dart';
import 'package:lavanda/services/network/dio_helper.dart';
import 'package:lavanda/services/session_manager.dart';

import 'controllers/category/category_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await SessionManager().loadSession();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FirebaseMessagingService.init();
  DioHelper.init();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/langs',
      fallbackLocale: Locale('en'),
      startLocale: Locale('en'),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primary,
        statusBarIconBrightness: Brightness.light, // Android icons
        statusBarBrightness: Brightness.light, // iOS icons
      ),
      child: ScreenUtilInit(
        designSize: Size(375, 812),
        child: MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => LoginCubit()),
            BlocProvider(create: (context) => RegisterCubit()),
            BlocProvider(create: (context) => CategoryCubit()),
            BlocProvider(create: (context) => ProductCubit()..loadFavourites()),
            BlocProvider(create: (context) => ProfileCubit()..initProfile()),
            BlocProvider(
              create: (context) => CartCubit()
                ..loadCartFromCache()
                ..getPaymentGateways()
                ..getAllCountries(),
            ),
            // BlocProvider(create: (context) => HomeCubit()..getBanners()..getCategories()..getTrendingProducts()..getSaleProducts()..getAllSectionsProducts(),),
            BlocProvider(create: (context) => HomeCubit()..loadHome()),
          ],
          child: MaterialApp.router(
            theme: ThemeData(
              scaffoldBackgroundColor: AppColors.primaryBackground,
            ),
            debugShowCheckedModeBanner: false,
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            title: 'Lavanda',
            routerConfig: AppRouter.router,
          ),
        ),
      ),
    );
  }
}

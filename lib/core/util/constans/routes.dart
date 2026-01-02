import 'package:flutter/material.dart';
import 'package:store_app_am/features/addresses/presentation/screens/addresses_screen.dart';
import 'package:store_app_am/features/home/presentation/widgets/cart_widget.dart';
import 'package:store_app_am/features/home/presentation/widgets/explore_widget.dart';
import 'package:store_app_am/features/home/presentation/screen/home_screen.dart';
import 'package:store_app_am/features/home/presentation/widgets/profile_widget.dart';
import 'package:store_app_am/features/map/presentation/screen/map_screen.dart';
import 'package:store_app_am/features/on_boarding/presentation/screen/widgets/on_boarding_screen.dart';
import 'package:store_app_am/features/product_details/presentation/screen/product_details_screen.dart';
import 'package:store_app_am/features/splash_screen/widgets/splash_screen.dart';

class Routes {
  static const String homeScreen = '/HomeScreen';

  static const String splashScreen = '/SplashScreen';
  static const String onboardingScreen = '/OnboardingScreen';
  static const String exploreWidget = '/ExploreWidget';
  static const String cartWidget = '/CartWidget';
  static const String profileWidget = '/ProfileWidget';
  static const String productDetailsScreen = '/ProductDetailsScreen';
  static const String addressesScreen = '/AddressesScreen';
  static const String mapScreen = '/MapScreen';
  
  static final Map<String, WidgetBuilder> routesApp = {
    homeScreen: (context) => HomeScreen(),
    splashScreen: (context) => SplashScreen(),
    onboardingScreen: (context) => OnboardingScreen(),
    exploreWidget: (context) => ExploreWidget(),
    cartWidget: (context) => CartWidget(),
    profileWidget: (context) => ProfileWidget(),
    productDetailsScreen: (context) => ProductDetailsScreen(),
    addressesScreen: (context) => AddressesScreen(),
    mapScreen: (context) => MapScreen(),
  };
}

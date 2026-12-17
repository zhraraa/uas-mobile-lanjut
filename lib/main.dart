import 'package:flutter/material.dart';
import 'package:uas_mobile_lanjut/core/constants/app_route.dart';
import 'package:uas_mobile_lanjut/screens/category_page.dart';
import 'package:uas_mobile_lanjut/screens/katalog_page.dart';
import 'package:uas_mobile_lanjut/screens/profile_page.dart';
import 'package:uas_mobile_lanjut/screens/cart_page.dart';
import 'package:uas_mobile_lanjut/screens/main_screen.dart';
import 'package:uas_mobile_lanjut/screens/detail_page.dart';
import 'package:uas_mobile_lanjut/screens/signin_page.dart';
import 'package:uas_mobile_lanjut/screens/signup_page.dart';
import 'package:uas_mobile_lanjut/screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mobile Lanjut',
      theme: AppTheme.theme,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash:(context) => const SplashScreen(),
        AppRoutes.register:(context) => const SignUpPage(),
        AppRoutes.login:(context) => const SignInPage(),
        AppRoutes.home:(context) => const MainScreen(),
        AppRoutes.productDetail:(context) {
          final productId = ModalRoute.of(context)!.settings.arguments as int;
          return DetailPage(productId: productId);
        },
        AppRoutes.cart:(context) => const CartPage(showBackButton: true),
      },
    );
  }
}
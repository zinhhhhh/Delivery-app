import 'package:flutter/material.dart';
import 'package:tesp_app/app/app_constants.dart';
import 'package:tesp_app/app/app_routes.dart';
import 'package:tesp_app/app/app_store.dart';
import 'package:tesp_app/data/mock_data.dart';
import 'package:tesp_app/screens/categories_page.dart';
import 'package:tesp_app/screens/checkout_page.dart';
import 'package:tesp_app/screens/grocery_splash_page.dart';
import 'package:tesp_app/screens/payment_page.dart';
import 'package:tesp_app/screens/profile_page.dart';
import 'package:tesp_app/screens/vegetables_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appStore,
      builder: (_, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Grocery Demo',
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: bgColor,
            colorScheme: ColorScheme.fromSeed(
              seedColor: accentColor,
              brightness: Brightness.light,
            ),
          ),
          initialRoute: AppRoutes.splash,
          routes: {
            AppRoutes.splash: (_) => const GrocerySplashPage(),
            AppRoutes.categories: (_) => const CategoriesPage(),
            AppRoutes.vegetables: (_) => VegetablesPage(
              title: 'Vegetables',
              products: getProductsByCategory('vegetables'),
            ),
            AppRoutes.checkout: (_) => const CheckoutPage(),
            AppRoutes.payment: (_) => const PaymentPage(),
            AppRoutes.profile: (_) => const ProfilePage(),
          },
        );
      },
    );
  }
}
import 'package:flutter/material.dart';

// Pages
import 'on_boarding.dart';
import 'login_page.dart';
import 'signup.dart';
import 'forget_password.dart';
import 'home_page.dart';
import 'search_page.dart';
import 'setting_page.dart';
import 'notifications_page.dart';
import 'language.dart';
import 'privacy_policy_page.dart';
import 'change_password_page.dart';
import 'aboutpage.dart';
import 'card_page.dart';
import 'add_product_page.dart';
import 'my_products_page.dart';
import 'seller_home.dart' hide NewHomePage;
import 'CheckoutScreen.dart';
import 'orders_page.dart';
import 'seller_profile_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

// =======================
// ROOT APP
// =======================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Brandly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'Roboto',
        useMaterial3: true,
      ),

      // 👇 مباشرة بدون initialization
      home: const SplashScreen(),

      routes: {
        '/login': (context) => LoginPage(),
        '/signup': (context) => const SignUpPage(),
        '/forgot-password': (context) => const ForgotPasswordPage(),
        '/home': (context) => const NewHomePage(),
        '/search': (context) => const productSearchPage(),
        '/settings': (context) => const SettingsPage(),
        '/seller-home': (context) => const SellerHomePage(),
        '/cart': (context) => const CartPage(),
        '/aboutpage': (context) => const AboutPage(),
        '/language': (context) => LanguagePage(),
        '/policy': (context) => const PrivacyPolicyPage(),
        '/notification': (context) => const NotificationsPage(),
        '/change-password': (context) => const ChangePasswordPage(),
        '/add-product': (context) => const AddProductPage(),
        '/my-products': (context) => const MyProductsPage(),
        '/seller_profile': (context) => const SellerMyProfilePage(),

        // Checkout with arguments
        '/checkout': (context) {
          final args = ModalRoute.of(context)!.settings.arguments
              as Map<String, dynamic>;

          return CheckoutScreen(
            profileName: args['profileName'],
            subtotal: args['subtotal'],
            discount: args['discount'],
            appliedPromo: args['appliedPromo'],
            cartItems: args['cartItems'],
          );
        },

        '/order-page': (context) => const OrderHistoryPage(),
      },
    );
  }
}

import 'package:campusmarket/cartScreen.dart';
import 'package:campusmarket/getstarted.dart';
import 'package:campusmarket/homeScreen.dart';
import 'package:campusmarket/login.dart';
import 'package:campusmarket/productDetailScreen.dart';
import 'package:campusmarket/profileScreen.dart';
import 'package:campusmarket/register.dart';
import 'package:campusmarket/shopScreen.dart';
import 'package:campusmarket/wishlistScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
   WidgetsFlutterBinding.ensureInitialized();
  Future.delayed(const Duration(seconds: 4));
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return MaterialApp(
      title: 'StyleHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFFFDB912),
        scaffoldBackgroundColor: const Color(0xFFF9F8F8),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFFF9F8F8),
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            fontFamily: 'Montserrat',
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: Color(0xFFFDB912),
          unselectedItemColor: Colors.black54,
        ),
        fontFamily: 'Montserrat',
      ),
      initialRoute: '/',
      routes: {
          '/': (context) => const GetStartedScreen(),
        '/home': (context) => const HomeScreen(),
        '/shop': (context) => const ShopScreen(),
        '/cart': (context) => const CartScreen(),
        '/wishlist': (context) => const WishlistScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/product': (context) => const ProductDetailScreen(),
         '/login': (context) => const LoginScreen(),
  '/register': (context) => const RegisterScreen(),
      },
    );
  }
}
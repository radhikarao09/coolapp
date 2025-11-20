import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/vendor_cart_items.dart';
import 'screens/shopping_cart.dart';
import 'screens/order_page.dart';
import 'screens/vendor_dashboard.dart';

void main() {
  runApp(const FreshCartApp());
}

class FreshCartApp extends StatelessWidget {
  const FreshCartApp({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = const Color(0xFF4CAF50);
    final accent = const Color(0xFFFFB300);

    return MaterialApp(
      title: 'Fresh Cart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: primary,
        colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary, secondary: accent),
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        appBarTheme: AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 2,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (c) => const SplashScreen(),
        '/login': (c) => const LoginScreen(),
        '/home': (c) => const HomeScreen(),
        '/vendor_items': (c) => const VendorCartItemsPage(),
        '/cart': (c) => const ShoppingCartPage(),
        '/order': (c) => const OrderPage(),
        '/vendor_dashboard': (c) => const VendorDashboardPage(),
      },
    );
  }
}

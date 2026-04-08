import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:luxe_fashion/core/theme/app_theme.dart';
import 'package:luxe_fashion/features/auth/screens/loading_screen.dart';
import 'package:luxe_fashion/features/cart/providers/cart_provider.dart';
import 'package:luxe_fashion/features/wishlist/providers/wishlist_provider.dart';

void main() {
  runApp(const LuxeFashionApp());
}

class LuxeFashionApp extends StatelessWidget {
  const LuxeFashionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => WishlistProvider()),
      ],
      child: MaterialApp(
        title: 'LuxeFashion',
        theme: AppTheme.theme,
        debugShowCheckedModeBanner: false,
        home: const LoadingScreen(),
      ),
    );
  }
}

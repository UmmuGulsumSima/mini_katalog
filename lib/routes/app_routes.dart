import 'package:flutter/material.dart';

import '../models/product.dart';
import '../screens/cart_screen.dart';
import '../screens/home_screen.dart';
import '../screens/product_detail_screen.dart';

/// Named Routes tanımları.
class AppRoutes {
  static const String home = '/';
  static const String productDetail = '/product-detail';
  static const String cart = '/cart';

  /// Route Arguments ile sayfalar arası veri taşıma burada yönetilir.
  /// Detay sayfasına `arguments: product` ile bir [Product] nesnesi gönderilir.
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );

      case productDetail:
        final args = settings.arguments;
        if (args is Product) {
          return MaterialPageRoute(
            builder: (_) => ProductDetailScreen(product: args),
            settings: settings,
          );
        }
        return _errorRoute('Ürün bilgisi bulunamadı.');

      case cart:
        return MaterialPageRoute(
          builder: (_) => const CartScreen(),
          settings: settings,
        );

      default:
        return _errorRoute('Sayfa bulunamadı: ${settings.name}');
    }
  }

  static Route<dynamic> _errorRoute(String message) {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Hata')),
        body: Center(child: Text(message)),
      ),
    );
  }
}

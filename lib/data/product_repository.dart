import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verilerini sağlayan sınıf.
///
/// Eğitim kapsamında ekstra paket (http vb.) kullanılmadığından,
/// https://wantapi.com/products.php adresinden alınan JSON cevabı
/// `assets/data/products.json` dosyasına kaydedilmiş ve buradan
/// okunarak "API simülasyonu" yapılmıştır.
class ProductRepository {
  static const String bannerUrl = 'https://wantapi.com/assets/banner.png';
  static const String _assetPath = 'assets/data/products.json';

  /// Basit önbellek: JSON bir kez okunur.
  List<Product>? _cache;

  Future<List<Product>> fetchProducts() async {
    if (_cache != null) return _cache!;

    // Gerçek bir ağ isteğini taklit etmek için kısa bir gecikme.
    await Future<void>.delayed(const Duration(milliseconds: 400));

    final String raw = await rootBundle.loadString(_assetPath);
    final Map<String, dynamic> decoded = jsonDecode(raw) as Map<String, dynamic>;

    if (decoded['status'] != 'success') {
      throw Exception('Veri alınamadı');
    }

    final List<dynamic> list = decoded['data'] as List<dynamic>;
    _cache = list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }
}

/// Ürün model sınıfı.
///
/// JSON'dan nesneye (fromJson) ve nesneden JSON'a (toJson) dönüşümü
/// gösteren temel veri modelidir. Null Safety kurallarına uygundur.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String price; // Örn: "$2,499" (API'den geldiği gibi)
  final String currency;
  final String image; // Ağ (network) görsel adresi
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.currency,
    required this.image,
    this.specs = const {},
  });

  /// JSON (Map) -> Product
  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'];
    final specs = <String, String>{};
    if (rawSpecs is Map) {
      rawSpecs.forEach((key, value) {
        specs[key.toString()] = value.toString();
      });
    }

    return Product(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      tagline: json['tagline'] as String? ?? '',
      description: json['description'] as String? ?? '',
      price: json['price'] as String? ?? '\$0',
      currency: json['currency'] as String? ?? 'USD',
      image: json['image'] as String? ?? '',
      specs: specs,
    );
  }

  /// Product -> JSON (Map)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'tagline': tagline,
      'description': description,
      'price': price,
      'currency': currency,
      'image': image,
      'specs': specs,
    };
  }

  /// "$2,499" gibi metin fiyatı sayıya çevirir (sepet toplamı için).
  double get priceValue {
    final cleaned = price.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  /// Ürün adına göre basit kategori çıkarımı (filtreleme için).
  String get category {
    final n = name.toLowerCase();
    if (n.contains('iphone')) return 'iPhone';
    if (n.contains('mac')) return 'Mac';
    if (n.contains('ipad')) return 'iPad';
    if (n.contains('watch')) return 'Watch';
    if (n.contains('airpods') || n.contains('homepod')) return 'Audio';
    return 'Other';
  }

  @override
  bool operator ==(Object other) => other is Product && other.id == id;

  @override
  int get hashCode => id.hashCode;
}

import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/state/cart_controller.dart';
import 'package:mini_katalog/utils/formatters.dart';

void main() {
  final json = {
    'id': 7,
    'name': 'MacBook Pro 14"',
    'tagline': 'Pro to the max.',
    'description': 'Test',
    'price': '\$1,599',
    'currency': 'USD',
    'image': 'https://wantapi.com/assets/images/macbook_silver.png',
    'specs': {'chip': 'M3 Pro'},
  };

  group('Product model', () {
    test('fromJson / toJson', () {
      final p = Product.fromJson(json);
      expect(p.id, 7);
      expect(p.specs['chip'], 'M3 Pro');
      expect(p.toJson()['name'], 'MacBook Pro 14"');
    });

    test('priceValue ve kategori', () {
      final p = Product.fromJson(json);
      expect(p.priceValue, 1599);
      expect(p.category, 'Mac');
    });
  });

  group('CartController', () {
    test('ekleme, azaltma, toplam', () {
      final cart = CartController();
      final p = Product.fromJson(json);
      cart.add(p);
      cart.add(p);
      expect(cart.totalCount, 2);
      expect(formatPrice(cart.totalPrice), '\$3,198');
      cart.decrease(p);
      expect(cart.totalCount, 1);
      cart.decrease(p);
      expect(cart.isEmpty, true);
    });
  });
}

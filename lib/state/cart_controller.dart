import 'package:flutter/widgets.dart';

import '../models/product.dart';

/// Sepet satırı: ürün + adet
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.priceValue * quantity;
}

/// Basit sepet state yönetimi (simülasyon).
///
/// Ekstra paket kullanılmadan Flutter'ın kendi [ChangeNotifier] sınıfı ile
/// yazılmıştır. Değişiklik olduğunda `notifyListeners()` çağrılır ve
/// sepeti dinleyen widget'lar yeniden çizilir.
class CartController extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  /// Sepetteki toplam ürün adedi (badge için)
  int get totalCount => _items.fold(0, (sum, item) => sum + item.quantity);

  /// Sepet toplam tutarı
  double get totalPrice => _items.fold(0.0, (sum, item) => sum + item.total);

  int quantityOf(Product product) {
    for (final item in _items) {
      if (item.product == product) return item.quantity;
    }
    return 0;
  }

  void add(Product product) {
    for (final item in _items) {
      if (item.product == product) {
        item.quantity++;
        notifyListeners();
        return;
      }
    }
    _items.add(CartItem(product: product));
    notifyListeners();
  }

  /// Adedi bir azaltır; adet 0 olursa ürünü sepetten çıkarır.
  void decrease(Product product) {
    for (final item in _items) {
      if (item.product == product) {
        if (item.quantity > 1) {
          item.quantity--;
        } else {
          _items.remove(item);
        }
        notifyListeners();
        return;
      }
    }
  }

  void remove(Product product) {
    _items.removeWhere((item) => item.product == product);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}

/// Sepeti widget ağacının tamamına ulaştıran InheritedNotifier.
///
/// Kullanım: `CartScope.of(context).add(product);`
class CartScope extends InheritedNotifier<CartController> {
  const CartScope({
    super.key,
    required CartController controller,
    required super.child,
  }) : super(notifier: controller);

  static CartController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope bulunamadı. MaterialApp CartScope ile sarılmalı.');
    return scope!.notifier!;
  }
}

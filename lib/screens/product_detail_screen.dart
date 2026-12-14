import 'package:flutter/material.dart';

import '../models/product.dart';
import '../routes/app_routes.dart';
import '../state/cart_controller.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/cart_icon_button.dart';
import '../widgets/product_image.dart';

/// Ürün detay sayfası.
/// Ürün bilgisi Route Arguments ile ana sayfadan gelir.
class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  void _addToCart(BuildContext context) {
    CartScope.of(context).add(product);

    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text('${product.name} sepete eklendi'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'SEPETİ GÖR',
          onPressed: () => navigator.pushNamed(AppRoutes.cart),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final inCart = CartScope.of(context).quantityOf(product);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leadingWidth: 96,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(foregroundColor: AppColors.textPrimary),
          icon: const Icon(Icons.arrow_back_ios_new, size: 18),
          label: const Text(
            'Geri',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        actions: const [CartIconButton(), SizedBox(width: 4)],
      ),
      body: ListView(
        children: [
          // Büyük ürün görseli
          Container(
            height: 320,
            color: AppColors.surface,
            padding: const EdgeInsets.all(24),
            child: ProductImage(
              url: product.image,
              heroTag: 'product-${product.id}',
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product.name,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  product.tagline,
                  style: const TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                Text('Açıklama',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(product.description,
                    style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 24),
                Text('Teknik özellikler',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 10),
                _SpecsRow(specs: product.specs),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.divider)),
          ),
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Fiyat',
                    style:
                        TextStyle(fontSize: 12, color: AppColors.textSecondary),
                  ),
                  Text(
                    product.price,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _addToCart(context),
                  icon: const Icon(Icons.add_shopping_cart, size: 20),
                  label: Text(
                    inCart > 0 ? 'Sepete ekle ($inCart)' : 'Sepete ekle',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Teknik özellikleri yan yana kutucuklar halinde gösterir.
class _SpecsRow extends StatelessWidget {
  final Map<String, String> specs;

  const _SpecsRow({required this.specs});

  @override
  Widget build(BuildContext context) {
    if (specs.isEmpty) {
      return const Text('-');
    }
    final entries = specs.entries.toList();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < entries.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _localizedSpecName(entries[i].key),
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    entries[i].value,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }

  String _localizedSpecName(String key) {
    switch (key.toLowerCase()) {
      case 'chip':
        return 'İşlemci';
      case 'material':
        return 'Malzeme';
      case 'camera':
        return 'Kamera';
      case 'display':
      case 'screen':
        return 'Ekran';
      case 'battery':
        return 'Pil';
      case 'case':
        return 'Kasa';
      case 'brightness':
        return 'Parlaklık';
      case 'gps':
        return 'GPS';
      case 'feature':
        return 'Özellik';
      case 'carbon':
        return 'Karbon';
      case 'os':
        return 'İşletim sistemi';
      case 'control':
        return 'Kontrol';
      case 'audio':
        return 'Ses';
      case 'driver':
        return 'Sürücü';
      case 'cancellation':
        return 'Gürültü engelleme';
      case 'materials':
        return 'Malzeme';
      case 'home':
        return 'Akıllı ev';
      case 'sensing':
        return 'Algılama';
      case 'size':
        return 'Boyut';
      case 'connectivity':
        return 'Bağlantı';
      case 'weight':
        return 'Ağırlık';
      case 'design':
        return 'Tasarım';
      case 'ports':
        return 'Bağlantılar';
      case 'colors':
        return 'Renkler';
      case 'id':
        return 'Kimlik';
      case 'pencil':
        return 'Kalem';
      default:
        return capitalize(key);
    }
  }
}

import 'package:flutter/material.dart';

import '../routes/app_routes.dart';
import '../state/cart_controller.dart';
import '../theme/app_theme.dart';

/// Sağ üstteki sepet ikonu. Sepetteki ürün sayısını rozet (badge) ile gösterir.
/// Sepet değiştikçe otomatik güncellenir (basit state güncelleme).
class CartIconButton extends StatelessWidget {
  const CartIconButton({super.key});

  @override
  Widget build(BuildContext context) {
    final count = CartScope.of(context).totalCount;

    return IconButton(
      tooltip: 'Sepet',
      onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
      icon: Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.shopping_bag_outlined, size: 26),
          if (count > 0)
            Positioned(
              right: -6,
              top: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                constraints: const BoxConstraints(minWidth: 18),
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
                child: Text(
                  '$count',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

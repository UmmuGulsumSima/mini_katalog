import 'package:flutter/material.dart';

import '../data/product_repository.dart';

/// Ana sayfadaki kampanya banner'ı.
/// Görsel ağdan yüklenir; erişilemezse yerel asset banner gösterilir.
class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: AspectRatio(
        aspectRatio: 1000 / 300,
        child: Image.network(
          ProductRepository.bannerUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Image.asset(
            'assets/images/banner.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}

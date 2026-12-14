import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Ürün görselini ağdan yükler.
/// Yüklenirken gösterge, hata olursa yerel (asset) yer tutucu görsel gösterir.
class ProductImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final String? heroTag;

  const ProductImage({
    super.key,
    required this.url,
    this.fit = BoxFit.contain,
    this.width,
    this.height,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final image = Image.network(
      url,
      fit: fit,
      width: width,
      height: height,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return const Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.textSecondary,
            ),
          ),
        );
      },
      errorBuilder: (context, error, stackTrace) {
        // İnternet yoksa yerel asset görseli kullanılır (Image.asset örneği)
        return Image.asset(
          'assets/images/placeholder.png',
          fit: BoxFit.contain,
          width: width,
          height: height,
        );
      },
    );

    if (heroTag == null) return image;
    return Hero(tag: heroTag!, child: image);
  }
}

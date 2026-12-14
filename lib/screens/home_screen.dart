import 'package:flutter/material.dart';

import '../data/product_repository.dart';
import '../models/product.dart';
import '../routes/app_routes.dart';
import '../state/cart_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/category_chips.dart';
import '../widgets/product_card.dart';
import '../widgets/search_field.dart';

/// Ana sayfa:
/// başlık + arama + kategori filtresi + GridView ürün listesi.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const String _allCategory = 'All';

  final ProductRepository _repository = ProductRepository();
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  late Future<List<Product>> _productsFuture;
  String _query = '';
  String _selectedCategory = _allCategory;

  @override
  void initState() {
    super.initState();
    _productsFuture = _repository.fetchProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  /// Basit arama + kategori filtreleme
  List<Product> _filter(List<Product> products) {
    final q = _query.trim().toLowerCase();
    return products.where((p) {
      final matchesCategory =
          _selectedCategory == _allCategory || p.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.tagline.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<String> _categoriesOf(List<Product> products) {
    final set = <String>{};
    for (final p in products) {
      set.add(p.category);
    }
    return [_allCategory, ...set];
  }

  void _openDetail(Product product) {
    // Route Arguments: seçilen ürün detay sayfasına gönderilir.
    Navigator.pushNamed(context, AppRoutes.productDetail, arguments: product);
  }

  Future<void> _retry() async {
    setState(() {
      _productsFuture = _repository.fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: SafeArea(
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFE7ECFF), Colors.white],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.card_giftcard,
                        size: 38, color: Color(0xFF10245C)),
                    SizedBox(width: 12),
                    Text(
                      'Tecnolojiaa Store',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF10245C),
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.home_outlined),
                title: const Text('Keşfet'),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.shopping_bag_outlined),
                title: const Text('Sepet'),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, AppRoutes.cart);
                },
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: FutureBuilder<List<Product>>(
          future: _productsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return _ErrorView(onRetry: _retry);
            }

            final products = snapshot.data ?? const <Product>[];
            final filtered = _filter(products);

            return GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Scrollbar(
                controller: _scrollController,
                thumbVisibility: true,
                interactive: true,
                child: CustomScrollView(
                  controller: _scrollController,
                  slivers: [
                    SliverToBoxAdapter(child: _buildHeader(context)),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          SearchField(
                            controller: _searchController,
                            onChanged: (value) =>
                                setState(() => _query = value),
                          ),
                          const SizedBox(height: 14),
                          CategoryChips(
                            categories: _categoriesOf(products),
                            selected: _selectedCategory,
                            onSelected: (c) =>
                                setState(() => _selectedCategory = c),
                          ),
                          const SizedBox(height: 16),
                        ]),
                      ),
                    ),
                    if (filtered.isEmpty)
                      const SliverToBoxAdapter(child: _NoResultView())
                    else
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        sliver: SliverToBoxAdapter(
                          // GridView ile kart tabanlı ürün listesi.
                          // Sayfanın tamamı tek parça kaysın diye GridView'in
                          // kendi kaydırması kapatıldı (shrinkWrap + NeverScrollable).
                          child: GridView.builder(
                            primary: false,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: filtered.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 16,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.62,
                            ),
                            itemBuilder: (context, index) {
                              final product = filtered[index];
                              return ProductCard(
                                product: product,
                                onTap: () => _openDetail(product),
                                onAddToCart: () => _addToCart(product),
                              );
                            },
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _addToCart(Product product) {
    CartScope.of(context).add(product);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} sepete eklendi'),
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: 'Sepeti gör',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
          ),
        ),
      );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      height: 112,
      margin: const EdgeInsets.fromLTRB(12, 10, 12, 4),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFE8EDFF).withValues(alpha: 0.9),
            Colors.white,
            const Color(0xFFEEF1FF),
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFD9E3FF), width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A193E88),
            blurRadius: 16,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          _headerButton(
            icon: Icons.menu,
            tooltip: 'Menüyü aç',
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              children: [
                const _BrandMark(),
                const SizedBox(width: 4),
                const Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Tecnolojiaa',
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: 20,
                            height: 0.98,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.8,
                            color: Color(0xFF10245C),
                          ),
                        ),
                      ),
                      Text(
                        'Store',
                        style: TextStyle(
                          fontSize: 22,
                          height: 0.98,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                          color: Color(0xFF2879F6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          _headerButton(
            icon: Icons.shopping_cart_outlined,
            tooltip: 'Sepet',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.cart),
            badgeCount: CartScope.of(context).totalCount,
            showBadge: true,
          ),
        ],
      ),
    );
  }

  Widget _headerButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    int badgeCount = 0,
    bool showBadge = false,
  }) {
    return Material(
      color: Colors.white,
      elevation: 3,
      shape: const CircleBorder(),
      child: SizedBox(
        width: 48,
        height: 48,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton(
              onPressed: onPressed,
              tooltip: tooltip,
              icon: Icon(icon, color: const Color(0xFF10245C), size: 24),
            ),
            if (showBadge)
              Positioned(
                right: -2,
                top: -2,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  constraints: const BoxConstraints(minWidth: 18),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white, width: 1.5),
                  ),
                  child: Text(
                    '$badgeCount',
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
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 58,
      height: 64,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          Transform.rotate(
            angle: -0.28,
            child: Container(
              width: 58,
              height: 20,
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFF2879F6), width: 2.5),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
          ),
          const Positioned(
            top: 7,
            right: 2,
            child: Icon(Icons.auto_awesome, size: 15, color: Color(0xFF1555C0)),
          ),
          const Positioned(
            bottom: 9,
            child: Icon(Icons.shopping_bag, size: 42, color: Color(0xFF10245C)),
          ),
        ],
      ),
    );
  }
}

class _NoResultView extends StatelessWidget {
  const _NoResultView();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(Icons.search_off, size: 48, color: AppColors.textSecondary),
          SizedBox(height: 12),
          Text(
            'Ürün bulunamadı',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4),
          Text(
            'Başka bir kelime ya da kategori deneyin.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorView({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off,
                size: 48, color: AppColors.textSecondary),
            const SizedBox(height: 12),
            const Text('Ürünler yüklenemedi.'),
            const SizedBox(height: 16),
            SizedBox(
              width: 160,
              child: ElevatedButton(
                onPressed: onRetry,
                child: const Text('Tekrar dene'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

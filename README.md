# Tecnolojiaa Store

**Tecnolojiaa Store**, Flutter ile geliştirilmiş; ürünleri listeleyen, ürün detayını gösteren ve basit bir sepet simülasyonu içeren mini e-ticaret katalog uygulamasıdır. *Flutter Günlük Eğitim* kapsamındaki final projesidir.

## Kısa Açıklama

Uygulama üç ana ekrandan oluşur:

| Ekran | İçerik |
|---|---|
| **Keşfet (Ana sayfa)** | Başlık, ürün arama kutusu, kategori filtreleri ve 2 sütunlu kaydırılabilir ürün kartları |
| **Ürün Detayı** | Büyük ürün görseli, ad, Türkçe slogan ve açıklama, teknik özellikler ve "Sepete ekle" butonu |
| **Sepet** | Sepetteki ürünler, adet artırma/azaltma, toplam tutar, sipariş simülasyonu ve boş sepet ekranı |

Ürün verileri eğitim amaçlı **https://wantapi.com/products.php** adresinden alınmış, Türkçe ürün açıklamaları ve teknik özelliklerle `assets/data/products.json` dosyasına kaydedilmiştir (JSON simülasyonu). Ürün görselleri ağdan (`Image.network`) yüklenir; internet yoksa yerel görsellere (`Image.asset`) geri döner.

> Bu adresler gerçek bir e-ticaret altyapısını temsil etmez. Ürün adları ve markalar sahiplerine aittir; proje yalnızca eğitim amaçlıdır.

## Kullanılan Flutter Sürümü

- **Flutter:** 3.38.5 (stable)
- **Dart:** 3.10.4
- Desteklenen minimum sürüm: Dart `>=3.6.0` (Flutter 3.27 ve üzeri)
- Ek paket: **yok** (yalnızca `material.dart` ve Flutter SDK'sı)

## Çalıştırma Adımları

### Gereksinimler
- Flutter SDK, Dart SDK
- Visual Studio Code (Flutter + Dart eklentileri)
- Android Studio (Android Emulator için) veya fiziksel Android cihaz

### 1. Projeyi klonlayın
```bash
git clone https://github.com/UmmuGulsumSima/mini_katalog.git
cd mini_katalog
```

### 2. Bağımlılıkları yükleyin
```bash
flutter pub get
```
Android proje dosyaları depoda hazırdır. iOS'ta çalıştırmak isterseniz Flutter ile iOS platform dosyalarını ayrıca oluşturabilirsiniz.

### 3. Uygulamayı çalıştırın
```bash
flutter devices          # emülatör / cihaz görünüyor mu?
flutter run
```
VS Code'da: `lib/main.dart` açıkken **F5** (Run > Start Debugging).

### 4. Testler (isteğe bağlı)
```bash
flutter test
```

## Proje Klasör Yapısı

```
mini_katalog/
├── assets/
│   ├── data/products.json        # JSON veri kaynağı (API simülasyonu)
│   └── images/                   # placeholder.png, banner.png (yerel yedek görseller)
├── lib/
│   ├── main.dart                 # Uygulama girişi, tema, route ve sepet kurulumu
│   ├── models/product.dart       # Product modeli (fromJson / toJson)
│   ├── data/product_repository.dart  # JSON okuma (rootBundle)
│   ├── state/cart_controller.dart    # Sepet state'i (ChangeNotifier + InheritedNotifier)
│   ├── routes/app_routes.dart    # Named Routes + Route Arguments
│   ├── theme/app_theme.dart      # Renkler ve tema
│   ├── utils/formatters.dart     # Fiyat biçimlendirme
│   ├── screens/
│   │   ├── home_screen.dart          # Keşfet / ürün listesi (GridView.builder)
│   │   ├── product_detail_screen.dart
│   │   └── cart_screen.dart
│   └── widgets/                  # Tekrar kullanılabilir bileşenler
│       ├── product_card.dart, product_image.dart, promo_banner.dart
│       ├── search_field.dart, category_chips.dart, cart_icon_button.dart
├── screenshots/                  # Uygulama ekran görüntüleri
├── test/
│   ├── app_test.dart             # Model ve sepet birim testleri
│   └── category_chips_test.dart  # Kategori çipleri widget testi
└── pubspec.yaml
```

## Eğitimde Kazanılan Konuların Projedeki Karşılığı

| Konu | Dosya |
|---|---|
| Stateless / Stateful widget | `main.dart`, `home_screen.dart`, `product_card.dart` |
| Row, Column, Container, Padding, Expanded, Align | Tüm ekranlar |
| Navigator.push / pop, MaterialPageRoute, Named Routes | `app_routes.dart`, `product_detail_screen.dart` |
| Route Arguments (sayfalar arası veri taşıma) | `home_screen.dart` → `app_routes.dart` → `product_detail_screen.dart` |
| JSON, model sınıfı, fromJson / toJson | `product.dart`, `product_repository.dart` |
| ListView.builder | `cart_screen.dart` |
| GridView ile kart tasarımı | `home_screen.dart` (`GridView.builder`), `product_card.dart` |
| Image.asset / Image.network | `product_image.dart` (ağ görseli, internet yoksa yerel `placeholder.png`) |
| Arama ve filtreleme | `home_screen.dart` (`_filter`) |
| Basit state güncelleme (setState + ChangeNotifier) | `home_screen.dart`, `cart_controller.dart` |
| Asset yönetimi | `pubspec.yaml`, `assets/` |

## Ekran Görüntüleri

| Keşfet (Ana sayfa) | Ürün Detayı | Sepet | Boş Sepet |
|---|---|---|---|
| ![Ana sayfa](screenshots/01_home.png) | ![Ürün detayı](screenshots/02_detail.png) | ![Sepet](screenshots/03_cart.png) | ![Boş sepet](screenshots/04_empty_cart.png) |

## Veri Kaynakları
- Ürün verileri: https://wantapi.com/products.php

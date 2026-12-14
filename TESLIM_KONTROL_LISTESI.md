# Teslim Kontrol Listesi

Yönergenin 9. maddesine göre teslimden önce hepsini işaretleyin.

## 1. Çalıştır ve ekran görüntülerini al
- [ ] README'deki Flutter ve Dart sürümleri kullanılan SDK sürümleriyle eşleşiyor
- [ ] Android Emulator veya fiziksel cihazda uygulama çalıştırıldı
- [ ] Ekran görüntüleri `screenshots/` klasörüne şu adlarla kaydedildi
      (emülatör yan menüsündeki kamera ikonu veya `adb shell screencap -p`):
  - [ ] `01_home.png` - Ana sayfa (başlık + ürün kartları görünür)
  - [ ] `02_detail.png` - Bir ürünün detay ekranı (ör. HomePod Mini)
  - [ ] `03_cart.png` - İçinde birkaç ürün olan sepet
  - [ ] `04_empty_cart.png` - Boş sepet ekranı

## 2. GitHub'a yükle
```bash
git init
git add .
git commit -m "Mini Katalog Uygulaması - final"
git branch -M main
git remote add origin https://github.com/UmmuGulsumSima/mini_katalog.git
git push -u origin main
```
- [ ] Repository **public**
- [ ] README'deki GitHub bağlantısı doğru
- [ ] README'de ekran görüntüleri GitHub sayfasında görünüyor

## 3. Teslim et
- [ ] Repository URL'i teslim edildi
- [ ] Ekran görüntüleri teslim edildi

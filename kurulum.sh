#!/bin/sh
# Mini Katalog - ilk kurulum betiği (macOS / Linux)
# Kullanım: sh kurulum.sh
set -e
cd "$(dirname "$0")"

echo "1/4 Platform klasörleri oluşturuluyor (flutter create)..."
flutter create . --project-name mini_katalog --platforms=android,ios
rm -f test/widget_test.dart

echo "2/4 Android internet izni ekleniyor..."
MANIFEST=android/app/src/main/AndroidManifest.xml
if ! grep -q "android.permission.INTERNET" "$MANIFEST"; then
  awk 'BEGIN{done=0} {print} /<manifest/ && !done {inside=1} inside && />/ && !done {print "    <uses-permission android:name=\"android.permission.INTERNET\"/>"; done=1; inside=0}' "$MANIFEST" > "$MANIFEST.tmp"
  mv "$MANIFEST.tmp" "$MANIFEST"
fi

echo "3/4 Paketler alınıyor (flutter pub get)..."
flutter pub get

echo "4/4 README'ye Flutter sürümü yazılıyor..."
VER=$(flutter --version 2>/dev/null)
FLUTTER_V=$(echo "$VER" | sed -n 's/^Flutter \([0-9][^ ]*\).*/\1/p' | head -1)
DART_V=$(echo "$VER" | sed -n 's/.*Dart \([0-9][^ ]*\).*/\1/p' | head -1)
sed -i.bak "s/{{FLUTTER_VERSION}}/$FLUTTER_V (stable)/; s/{{DART_VERSION}}/$DART_V/" README.md && rm -f README.md.bak

echo ""
echo "Kurulum tamam. Çalıştırmak için: flutter run"

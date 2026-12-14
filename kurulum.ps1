# Mini Katalog - ilk kurulum betigi (Windows PowerShell)
# Kullanim: powershell -ExecutionPolicy Bypass -File .\kurulum.ps1
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "1/4 Platform klasorleri olusturuluyor (flutter create)..."
flutter create . --project-name mini_katalog --platforms=android,ios

# flutter create'in urettigi sablon test dosyasi bizim uygulamamizla uyumsuz
if (Test-Path "test/widget_test.dart") { Remove-Item "test/widget_test.dart" }

Write-Host "2/4 Android internet izni ekleniyor..."
$manifest = "android/app/src/main/AndroidManifest.xml"
$content = [System.IO.File]::ReadAllText((Resolve-Path $manifest))
if ($content -notmatch "android.permission.INTERNET") {
    $content = [regex]::Replace($content, '(<manifest[^>]*>)', "`$1`n    <uses-permission android:name=`"android.permission.INTERNET`"/>", 1)
    [System.IO.File]::WriteAllText((Resolve-Path $manifest), $content)
}

Write-Host "3/4 Paketler aliniyor (flutter pub get)..."
flutter pub get

Write-Host "4/4 README'ye Flutter surumu yaziliyor..."
$ver = (flutter --version) -join "`n"
$flutter = [regex]::Match($ver, 'Flutter\s+([0-9][^\s]*)').Groups[1].Value
$dart = [regex]::Match($ver, 'Dart\s+([0-9][^\s]*)').Groups[1].Value
$readme = [System.IO.File]::ReadAllText((Resolve-Path "README.md"))
$readme = $readme.Replace("{{FLUTTER_VERSION}}", "$flutter (stable)").Replace("{{DART_VERSION}}", $dart)
[System.IO.File]::WriteAllText((Resolve-Path "README.md"), $readme)

Write-Host ""
Write-Host "Kurulum tamam. Calistirmak icin: flutter run" -ForegroundColor Green

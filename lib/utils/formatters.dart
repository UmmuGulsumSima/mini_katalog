/// Basit fiyat biçimlendirme: 2499.0 -> "$2,499"
String formatPrice(double value) {
  final whole = value.round().toString();
  final buffer = StringBuffer();
  for (int i = 0; i < whole.length; i++) {
    final positionFromEnd = whole.length - i;
    buffer.write(whole[i]);
    if (positionFromEnd > 1 && positionFromEnd % 3 == 1) {
      buffer.write(',');
    }
  }
  return '\$${buffer.toString()}';
}

/// "material" -> "Material"
String capitalize(String text) {
  if (text.isEmpty) return text;
  return text[0].toUpperCase() + text.substring(1);
}

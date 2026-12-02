/// Formats large integer counts concisely (e.g., 12400 -> "12.4k").
String formatCompactCount(int value) {
  if (value >= 1000) {
    return '${(value / 1000).toStringAsFixed(1)}k';
  }
  return '$value';
}

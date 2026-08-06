extension StringTruncation on String {
  String truncar(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength).trimRight()}…';
  }
}

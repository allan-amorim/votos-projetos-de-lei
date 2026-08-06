class ApiPage<T> {
  ApiPage({required this.items, required this.hasNext});

  final List<T> items;
  final bool hasNext;

  factory ApiPage.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    final dados = (json['dados'] as List? ?? const [])
        .cast<Map<String, dynamic>>()
        .map(fromJson)
        .toList();
    final links = (json['links'] as List? ?? const [])
        .cast<Map<String, dynamic>>();
    final hasNext = links.any((link) => link['rel'] == 'next');
    return ApiPage(items: dados, hasNext: hasNext);
  }
}

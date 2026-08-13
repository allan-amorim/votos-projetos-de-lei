class Frente {
  Frente({required this.id, required this.titulo});

  final int id;
  final String titulo;

  factory Frente.fromJson(Map<String, dynamic> json) {
    return Frente(
      id: (json['id'] as num).toInt(),
      titulo: json['titulo'] as String? ?? '',
    );
  }
}

class Partido {
  Partido({required this.id, required this.sigla, required this.nome, this.urlLogo});

  final int id;
  final String sigla;
  final String nome;
  final String? urlLogo;

  factory Partido.fromJson(Map<String, dynamic> json) {
    return Partido(
      id: (json['id'] as num).toInt(),
      sigla: json['sigla'] as String? ?? '',
      nome: json['nome'] as String? ?? '',
      urlLogo: json['urlLogo'] as String?,
    );
  }
}

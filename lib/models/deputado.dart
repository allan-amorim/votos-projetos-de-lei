class Deputado {
  Deputado({
    required this.id,
    required this.nome,
    required this.siglaPartido,
    required this.siglaUf,
    this.urlFoto,
    this.email,
  });

  final int id;
  final String nome;
  final String siglaPartido;
  final String siglaUf;
  final String? urlFoto;
  final String? email;

  String get partidoUf {
    final partes = [
      if (siglaPartido.isNotEmpty) siglaPartido,
      if (siglaUf.isNotEmpty) siglaUf,
    ];
    return partes.join('-');
  }

  factory Deputado.fromJson(Map<String, dynamic> json) {
    return Deputado(
      id: (json['id'] as num).toInt(),
      nome: json['nome'] as String? ?? '',
      siglaPartido: json['siglaPartido'] as String? ?? '',
      siglaUf: json['siglaUf'] as String? ?? '',
      urlFoto: json['urlFoto'] as String?,
      email: json['email'] as String?,
    );
  }
}

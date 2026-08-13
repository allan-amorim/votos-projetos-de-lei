class PartidoDetalhe {
  PartidoDetalhe({
    required this.id,
    required this.sigla,
    required this.nome,
    this.urlLogo,
    this.numeroEleitoral,
    this.situacao,
    this.totalMembros,
    this.nomeLider,
  });

  final int id;
  final String sigla;
  final String nome;
  final String? urlLogo;
  final int? numeroEleitoral;
  final String? situacao;
  final int? totalMembros;
  final String? nomeLider;

  factory PartidoDetalhe.fromJson(Map<String, dynamic> json) {
    final status = json['status'] as Map<String, dynamic>? ?? const {};
    final lider = status['lider'] as Map<String, dynamic>?;
    return PartidoDetalhe(
      id: (json['id'] as num).toInt(),
      sigla: json['sigla'] as String? ?? '',
      nome: json['nome'] as String? ?? '',
      urlLogo: json['urlLogo'] as String?,
      numeroEleitoral: _asInt(json['numeroEleitoral']),
      situacao: status['situacao'] as String?,
      totalMembros: _asInt(status['totalMembros']),
      nomeLider: lider?['nome'] as String?,
    );
  }
}

/// A API da Câmara às vezes devolve campos numéricos como string
/// (ex: `status.totalMembros: "13"`), então aceitamos os dois formatos.
int? _asInt(Object? value) {
  if (value is num) return value.toInt();
  if (value is String) return int.tryParse(value);
  return null;
}

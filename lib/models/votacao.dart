class Votacao {
  Votacao({
    required this.id,
    required this.siglaOrgao,
    required this.descricao,
    this.data,
    this.aprovacao,
  });

  final String id;
  final String siglaOrgao;
  final String descricao;
  final DateTime? data;
  final bool? aprovacao;

  factory Votacao.fromJson(Map<String, dynamic> json) {
    return Votacao(
      id: json['id'].toString(),
      siglaOrgao: json['siglaOrgao'] as String? ?? '',
      descricao: json['descricao'] as String? ?? '',
      data: DateTime.tryParse(json['data'] as String? ?? ''),
      aprovacao: _parseAprovacao(json['aprovacao']),
    );
  }

  static bool? _parseAprovacao(dynamic valor) {
    if (valor == null) return null;
    if (valor is bool) return valor;
    if (valor is num) return valor != 0;
    return null;
  }
}

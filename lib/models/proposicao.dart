import 'tipo_proposicao.dart';

class Proposicao {
  Proposicao({
    required this.id,
    required this.siglaTipo,
    required this.numero,
    required this.ano,
    required this.ementa,
    this.dataApresentacao,
  });

  final int id;
  final String siglaTipo;
  final int numero;
  final int ano;
  final String ementa;
  final DateTime? dataApresentacao;

  String get identificacao => '$siglaTipo $numero/$ano';

  TipoProposicao? get tipo => TipoProposicao.values
      .where((t) => t.sigla == siglaTipo)
      .cast<TipoProposicao?>()
      .firstWhere((t) => t != null, orElse: () => null);

  factory Proposicao.fromJson(Map<String, dynamic> json) {
    return Proposicao(
      id: (json['id'] as num).toInt(),
      siglaTipo: json['siglaTipo'] as String? ?? '',
      numero: (json['numero'] as num?)?.toInt() ?? 0,
      ano: (json['ano'] as num?)?.toInt() ?? 0,
      ementa: json['ementa'] as String? ?? '',
      dataApresentacao: DateTime.tryParse(
        json['dataApresentacao'] as String? ?? '',
      ),
    );
  }
}

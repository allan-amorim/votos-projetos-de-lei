import 'deputado.dart';
import 'tipo_voto.dart';

class Voto {
  Voto({required this.tipoVoto, required this.deputado, this.dataRegistroVoto});

  final TipoVoto tipoVoto;
  final Deputado deputado;
  final DateTime? dataRegistroVoto;

  factory Voto.fromJson(Map<String, dynamic> json) {
    // A API da Câmara aninha o deputado sob a chave "deputado_" (com
    // underscore no final) na resposta de /votacoes/{id}/votos.
    final deputadoJson =
        (json['deputado_'] ?? json['deputado']) as Map<String, dynamic>? ??
        const {};
    return Voto(
      tipoVoto: TipoVoto.fromApiString(json['tipoVoto'] as String?),
      deputado: Deputado.fromJson(deputadoJson),
      dataRegistroVoto: DateTime.tryParse(
        json['dataRegistroVoto'] as String? ?? '',
      ),
    );
  }
}

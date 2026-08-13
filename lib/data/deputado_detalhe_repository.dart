import '../models/api_page.dart';
import '../models/deputado_detalhe.dart';
import '../models/discurso.dart';
import '../models/frente.dart';
import 'camara_api_client.dart';

class DeputadoDetalheRepository {
  DeputadoDetalheRepository(this._client);

  final CamaraApiClient _client;

  Future<DeputadoDetalhe> buscarDetalhe(int id) {
    return _client.getObject(
      '/deputados/$id',
      fromJson: DeputadoDetalhe.fromJson,
    );
  }

  Future<List<Frente>> buscarFrentes(int id) {
    return _client.getList('/deputados/$id/frentes', fromJson: Frente.fromJson);
  }

  Future<ApiPage<Discurso>> buscarDiscursos(
    int id, {
    required int pagina,
    int itens = 20,
  }) {
    // A API exige um intervalo de datas: sem dataInicio/dataFim ela sempre
    // retorna uma lista vazia, mesmo que o deputado tenha discursos registrados.
    final hoje = DateTime.now();
    final tresAnosAtras = DateTime(hoje.year - 3, hoje.month, hoje.day);
    return _client.getPage(
      '/deputados/$id/discursos',
      query: {
        'dataInicio': _formatarDataIso(tresAnosAtras),
        'dataFim': _formatarDataIso(hoje),
        'pagina': pagina.toString(),
        'itens': itens.toString(),
        'ordem': 'DESC',
        'ordenarPor': 'dataHoraInicio',
      },
      fromJson: Discurso.fromJson,
    );
  }

  String _formatarDataIso(DateTime data) {
    final mes = data.month.toString().padLeft(2, '0');
    final dia = data.day.toString().padLeft(2, '0');
    return '${data.year}-$mes-$dia';
  }
}

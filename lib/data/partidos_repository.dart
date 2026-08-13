import '../models/api_page.dart';
import '../models/deputado.dart';
import '../models/partido.dart';
import '../models/partido_detalhe.dart';
import 'camara_api_client.dart';

class PartidosRepository {
  PartidosRepository(this._client);

  final CamaraApiClient _client;

  Future<ApiPage<Partido>> buscarPartidos({
    String? sigla,
    required int pagina,
    required int itens,
  }) {
    return _client.getPage(
      '/partidos',
      query: {
        if (sigla != null && sigla.isNotEmpty) 'sigla': sigla,
        'pagina': pagina.toString(),
        'itens': itens.toString(),
        'ordem': 'ASC',
        'ordenarPor': 'sigla',
      },
      fromJson: Partido.fromJson,
    );
  }

  Future<PartidoDetalhe> buscarDetalhe(int id) {
    return _client.getObject('/partidos/$id', fromJson: PartidoDetalhe.fromJson);
  }

  Future<ApiPage<Deputado>> buscarMembros(
    int id, {
    required int pagina,
    int itens = 30,
  }) {
    return _client.getPage(
      '/partidos/$id/membros',
      query: {
        'pagina': pagina.toString(),
        'itens': itens.toString(),
        'ordem': 'ASC',
        'ordenarPor': 'nome',
      },
      fromJson: Deputado.fromJson,
    );
  }
}

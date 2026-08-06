import '../models/api_page.dart';
import '../models/deputado.dart';
import 'camara_api_client.dart';

class DeputadosRepository {
  DeputadosRepository(this._client);

  final CamaraApiClient _client;

  Future<ApiPage<Deputado>> buscarDeputados({
    String? nome,
    required int pagina,
    required int itens,
  }) {
    return _client.getPage(
      '/deputados',
      query: {
        if (nome != null && nome.isNotEmpty) 'nome': nome,
        'pagina': pagina.toString(),
        'itens': itens.toString(),
        'ordem': 'ASC',
        'ordenarPor': 'nome',
      },
      fromJson: Deputado.fromJson,
    );
  }
}

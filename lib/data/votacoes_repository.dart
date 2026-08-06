import '../models/voto.dart';
import 'camara_api_client.dart';

class VotacoesRepository {
  VotacoesRepository(this._client);

  final CamaraApiClient _client;

  final Map<String, List<Voto>> _votosCache = {};

  Future<List<Voto>> buscarVotos(String votacaoId) async {
    final cacheados = _votosCache[votacaoId];
    if (cacheados != null) return cacheados;

    final pagina = await _client.getPage<Voto>(
      '/votacoes/$votacaoId/votos',
      fromJson: Voto.fromJson,
    );
    _votosCache[votacaoId] = pagina.items;
    return pagina.items;
  }
}

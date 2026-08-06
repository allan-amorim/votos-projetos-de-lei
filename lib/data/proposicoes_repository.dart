import '../models/api_page.dart';
import '../models/proposicao.dart';
import '../models/tipo_proposicao.dart';
import '../models/votacao.dart';
import 'camara_api_client.dart';

class ProposicoesRepository {
  ProposicoesRepository(this._client);

  final CamaraApiClient _client;

  final Map<int, List<Votacao>> _votacoesCache = {};

  Future<ApiPage<Proposicao>> buscarProposicoes({
    required int ano,
    required TipoProposicao tipo,
    required int itens,
    int pagina = 1,
  }) {
    return _client.getPage(
      '/proposicoes',
      query: {
        'ano': ano.toString(),
        'siglaTipo': tipo.sigla,
        'itens': itens.toString(),
        'pagina': pagina.toString(),
        'ordem': 'DESC',
        'ordenarPor': 'id',
      },
      fromJson: Proposicao.fromJson,
    );
  }

  Future<List<Votacao>> buscarVotacoes(int proposicaoId) async {
    final cacheada = _votacoesCache[proposicaoId];
    if (cacheada != null) return cacheada;

    final pagina = await _client.getPage<Votacao>(
      '/proposicoes/$proposicaoId/votacoes',
      fromJson: Votacao.fromJson,
    );
    _votacoesCache[proposicaoId] = pagina.items;
    return pagina.items;
  }
}

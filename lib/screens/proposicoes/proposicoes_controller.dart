import 'package:flutter/foundation.dart';

import '../../data/api_exceptions.dart';
import '../../data/proposicoes_repository.dart';
import '../../models/proposicao.dart';
import '../../models/tipo_proposicao.dart';

class ProposicoesController extends ChangeNotifier {
  ProposicoesController(this._repository);

  final ProposicoesRepository _repository;

  bool isLoading = false;
  bool isLoadingMore = false;
  bool hasSearched = false;
  bool hasNext = false;
  String? errorMessage;
  List<Proposicao>? proposicoes;

  int _ano = DateTime.now().year;
  TipoProposicao _tipo = TipoProposicao.pl;
  int _itens = 0;
  int _pagina = 1;

  Future<void> buscar({
    required int ano,
    required TipoProposicao tipo,
    required int itens,
  }) async {
    _ano = ano;
    _tipo = tipo;
    _itens = itens;
    _pagina = 1;
    isLoading = true;
    hasSearched = true;
    errorMessage = null;
    notifyListeners();

    try {
      final pagina = await _repository.buscarProposicoes(
        ano: ano,
        tipo: tipo,
        itens: itens,
        pagina: _pagina,
      );
      proposicoes = pagina.items;
      hasNext = pagina.hasNext;
    } on ApiException catch (e) {
      errorMessage = e.message;
    } catch (e) {
      errorMessage = 'Ocorreu um erro inesperado: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> carregarMais() async {
    if (isLoadingMore || !hasNext) return;
    isLoadingMore = true;
    notifyListeners();

    try {
      final proximaPagina = _pagina + 1;
      final pagina = await _repository.buscarProposicoes(
        ano: _ano,
        tipo: _tipo,
        itens: _itens,
        pagina: proximaPagina,
      );
      proposicoes = [...?proposicoes, ...pagina.items];
      hasNext = pagina.hasNext;
      _pagina = proximaPagina;
    } catch (_) {
      // Mantém hasNext para permitir nova tentativa pelo botão "Carregar mais".
    } finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }
}

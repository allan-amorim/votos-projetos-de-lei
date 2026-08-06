import 'package:flutter/foundation.dart';

import '../../data/api_exceptions.dart';
import '../../data/proposicoes_repository.dart';
import '../../models/proposicao.dart';
import '../../models/tipo_proposicao.dart';

class ProposicoesController extends ChangeNotifier {
  ProposicoesController(this._repository);

  final ProposicoesRepository _repository;

  bool isLoading = false;
  bool hasSearched = false;
  String? errorMessage;
  List<Proposicao>? proposicoes;

  Future<void> buscar({
    required int ano,
    required TipoProposicao tipo,
    required int itens,
  }) async {
    isLoading = true;
    hasSearched = true;
    errorMessage = null;
    notifyListeners();

    try {
      final pagina = await _repository.buscarProposicoes(
        ano: ano,
        tipo: tipo,
        itens: itens,
      );
      proposicoes = pagina.items;
    } on ApiException catch (e) {
      errorMessage = e.message;
    } catch (e) {
      errorMessage = 'Ocorreu um erro inesperado: $e';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}

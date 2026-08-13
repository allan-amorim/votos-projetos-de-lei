import 'package:flutter/foundation.dart';

import '../../data/api_exceptions.dart';
import '../../data/partidos_repository.dart';
import '../../models/partido.dart';

class PartidosController extends ChangeNotifier {
  PartidosController(this._repository) {
    buscar('');
  }

  static const _itensPorPagina = 30;

  final PartidosRepository _repository;

  bool isLoading = true;
  bool isLoadingMore = false;
  bool hasNext = false;
  String? errorMessage;
  List<Partido> partidos = [];

  String _termoBusca = '';
  int _pagina = 1;

  String get termoBusca => _termoBusca;

  Future<void> buscar(String termo) async {
    _termoBusca = termo;
    _pagina = 1;
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final pagina = await _repository.buscarPartidos(
        sigla: _termoBusca,
        pagina: _pagina,
        itens: _itensPorPagina,
      );
      partidos = pagina.items;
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
      final pagina = await _repository.buscarPartidos(
        sigla: _termoBusca,
        pagina: proximaPagina,
        itens: _itensPorPagina,
      );
      partidos = [...partidos, ...pagina.items];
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

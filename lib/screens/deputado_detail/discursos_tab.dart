import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/api_exceptions.dart';
import '../../data/deputado_detalhe_repository.dart';
import '../../models/discurso.dart';
import '../../widgets/async_value_view.dart';
import 'discurso_list_item.dart';

class DiscursosTab extends StatefulWidget {
  const DiscursosTab({super.key, required this.deputadoId});

  final int deputadoId;

  @override
  State<DiscursosTab> createState() => _DiscursosTabState();
}

class _DiscursosTabState extends State<DiscursosTab> {
  static const _itensPorPagina = 20;

  late final DeputadoDetalheRepository _repository;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasNext = false;
  String? _errorMessage;
  List<Discurso>? _discursos;
  int _pagina = 1;

  @override
  void initState() {
    super.initState();
    _repository = context.read<DeputadoDetalheRepository>();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _pagina = 1;
    });
    try {
      final pagina = await _repository.buscarDiscursos(
        widget.deputadoId,
        pagina: _pagina,
        itens: _itensPorPagina,
      );
      setState(() {
        _discursos = pagina.items;
        _hasNext = pagina.hasNext;
      });
    } on ApiException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'Ocorreu um erro inesperado: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _carregarMais() async {
    if (_isLoadingMore || !_hasNext) return;
    setState(() => _isLoadingMore = true);
    try {
      final proximaPagina = _pagina + 1;
      final pagina = await _repository.buscarDiscursos(
        widget.deputadoId,
        pagina: proximaPagina,
        itens: _itensPorPagina,
      );
      setState(() {
        _discursos = [...?_discursos, ...pagina.items];
        _hasNext = pagina.hasNext;
        _pagina = proximaPagina;
      });
    } catch (_) {
      // Mantém hasNext para permitir nova tentativa pelo botão "Carregar mais".
    } finally {
      setState(() => _isLoadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AsyncValueView(
      isLoading: _isLoading,
      errorMessage: _errorMessage,
      data: _discursos,
      isEmpty: (lista) => lista.isEmpty,
      emptyMessage: 'Nenhum discurso registrado para este deputado.',
      onRetry: _carregar,
      builder: (context, discursos) => ListView.builder(
        padding: const EdgeInsets.only(bottom: 16, top: 8),
        itemCount: discursos.length + (_hasNext ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= discursos.length) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Center(
                child: _isLoadingMore
                    ? const CircularProgressIndicator()
                    : OutlinedButton(
                        onPressed: _carregarMais,
                        child: const Text('Carregar mais'),
                      ),
              ),
            );
          }
          return DiscursoListItem(discurso: discursos[index]);
        },
      ),
    );
  }
}

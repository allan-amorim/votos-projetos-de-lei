import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/api_exceptions.dart';
import '../../data/partidos_repository.dart';
import '../../models/deputado.dart';
import '../../models/partido.dart';
import '../../models/partido_detalhe.dart';
import '../../widgets/async_value_view.dart';
import '../deputados/deputado_list_item.dart';

class PartidoDetailScreen extends StatefulWidget {
  const PartidoDetailScreen({super.key, required this.partido});

  final Partido partido;

  @override
  State<PartidoDetailScreen> createState() => _PartidoDetailScreenState();
}

class _PartidoDetailScreenState extends State<PartidoDetailScreen> {
  static const _itensPorPagina = 30;

  late final PartidosRepository _repository;

  bool _isLoading = true;
  String? _errorMessage;
  PartidoDetalhe? _detalhe;

  bool _isLoadingMembros = true;
  bool _isLoadingMaisMembros = false;
  bool _hasNextMembros = false;
  String? _errorMembros;
  List<Deputado>? _membros;
  int _paginaMembros = 1;

  @override
  void initState() {
    super.initState();
    _repository = context.read<PartidosRepository>();
    _carregarDetalhe();
    _carregarMembros();
  }

  Future<void> _carregarDetalhe() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final detalhe = await _repository.buscarDetalhe(widget.partido.id);
      setState(() => _detalhe = detalhe);
    } on ApiException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'Ocorreu um erro inesperado: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _carregarMembros() async {
    setState(() {
      _isLoadingMembros = true;
      _errorMembros = null;
      _paginaMembros = 1;
    });
    try {
      final pagina = await _repository.buscarMembros(
        widget.partido.id,
        pagina: _paginaMembros,
        itens: _itensPorPagina,
      );
      setState(() {
        _membros = pagina.items;
        _hasNextMembros = pagina.hasNext;
      });
    } on ApiException catch (e) {
      setState(() => _errorMembros = e.message);
    } catch (e) {
      setState(() => _errorMembros = 'Ocorreu um erro inesperado: $e');
    } finally {
      setState(() => _isLoadingMembros = false);
    }
  }

  Future<void> _carregarMaisMembros() async {
    if (_isLoadingMaisMembros || !_hasNextMembros) return;
    setState(() => _isLoadingMaisMembros = true);
    try {
      final proximaPagina = _paginaMembros + 1;
      final pagina = await _repository.buscarMembros(
        widget.partido.id,
        pagina: proximaPagina,
        itens: _itensPorPagina,
      );
      setState(() {
        _membros = [...?_membros, ...pagina.items];
        _hasNextMembros = pagina.hasNext;
        _paginaMembros = proximaPagina;
      });
    } catch (_) {
      // Mantém hasNext para permitir nova tentativa pelo botão "Carregar mais".
    } finally {
      setState(() => _isLoadingMaisMembros = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final partido = widget.partido;
    // A listagem de partidos não traz `urlLogo` (só o endpoint de detalhe
    // retorna esse campo), então usamos o logo assim que `_detalhe` carrega.
    final urlLogo = _detalhe?.urlLogo ?? partido.urlLogo;

    return Scaffold(
      appBar: AppBar(title: Text(partido.sigla)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                      backgroundImage: (urlLogo != null && urlLogo.isNotEmpty)
                          ? CachedNetworkImageProvider(urlLogo)
                          : null,
                      child: (urlLogo == null || urlLogo.isEmpty)
                          ? const Icon(Icons.flag_outlined)
                          : null,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            partido.nome,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          if (_isLoading)
                            const SizedBox(
                              height: 16,
                              width: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          else if (_errorMessage != null)
                            Text(
                              _errorMessage!,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: Theme.of(context).colorScheme.error,
                                  ),
                            )
                          else if (_detalhe != null)
                            _DetalhePartidoInfo(detalhe: _detalhe!),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Membros',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: AsyncValueView(
              isLoading: _isLoadingMembros,
              errorMessage: _errorMembros,
              data: _membros,
              isEmpty: (lista) => lista.isEmpty,
              emptyMessage: 'Nenhum membro registrado para este partido.',
              onRetry: _carregarMembros,
              builder: (context, membros) => ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: membros.length + (_hasNextMembros ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= membros.length) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: _isLoadingMaisMembros
                            ? const CircularProgressIndicator()
                            : OutlinedButton(
                                onPressed: _carregarMaisMembros,
                                child: const Text('Carregar mais'),
                              ),
                      ),
                    );
                  }
                  return DeputadoListItem(deputado: membros[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DetalhePartidoInfo extends StatelessWidget {
  const _DetalhePartidoInfo({required this.detalhe});

  final PartidoDetalhe detalhe;

  @override
  Widget build(BuildContext context) {
    final outline = Theme.of(context).colorScheme.outline;
    final linhas = [
      if (detalhe.numeroEleitoral != null)
        'Número: ${detalhe.numeroEleitoral}',
      if (detalhe.totalMembros != null)
        'Membros: ${detalhe.totalMembros}',
      if (detalhe.nomeLider != null) 'Líder: ${detalhe.nomeLider}',
      if (detalhe.situacao != null) detalhe.situacao!,
    ];

    if (linhas.isEmpty) return const SizedBox.shrink();

    return Text(
      linhas.join(' • '),
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: outline),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/api_exceptions.dart';
import '../../data/votacoes_repository.dart';
import '../../models/tipo_voto.dart';
import '../../models/votacao.dart';
import '../../models/voto.dart';
import '../../services/vote_tally.dart';
import '../../utils/date_formatting.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/search_field.dart';
import 'voto_list_item.dart';

class VotacaoDetailScreen extends StatefulWidget {
  const VotacaoDetailScreen({super.key, required this.votacao});

  final Votacao votacao;

  @override
  State<VotacaoDetailScreen> createState() => _VotacaoDetailScreenState();
}

class _VotacaoDetailScreenState extends State<VotacaoDetailScreen> {
  late final VotacoesRepository _repository;
  bool _isLoading = true;
  String? _errorMessage;
  List<Voto>? _votos;
  String _termoBusca = '';

  @override
  void initState() {
    super.initState();
    _repository = context.read<VotacoesRepository>();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final votos = await _repository.buscarVotos(widget.votacao.id);
      setState(() => _votos = votos);
    } on ApiException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'Ocorreu um erro inesperado: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  List<Voto> _filtrar(List<Voto> votos) {
    final termo = _termoBusca.trim().toLowerCase();
    if (termo.isEmpty) return votos;
    return votos
        .where(
          (voto) =>
              voto.deputado.nome.toLowerCase().contains(termo) ||
              voto.deputado.siglaPartido.toLowerCase().contains(termo) ||
              voto.deputado.siglaUf.toLowerCase().contains(termo),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final votacao = widget.votacao;
    final votos = _votos;
    final tally = votos != null ? VoteTally.fromVotos(votos) : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Votação')),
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      votacao.descricao,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${votacao.siglaOrgao} • ${formatarDataHora(votacao.data)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.outline,
                      ),
                    ),
                    if (tally != null && tally.total > 0) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: tally.counts.entries
                            .map(
                              (entry) => Chip(
                                label: Text(
                                  '${entry.key.label}: ${entry.value}',
                                ),
                                backgroundColor: entry.key.color.withValues(
                                  alpha: 0.12,
                                ),
                                labelStyle: TextStyle(
                                  color: entry.key.color,
                                  fontWeight: FontWeight.w600,
                                ),
                                side: BorderSide(
                                  color: entry.key.color.withValues(
                                    alpha: 0.4,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
          if (_votos != null && _votos!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SearchField(
                hintText: 'Buscar por deputado ou partido',
                onChanged: (valor) => setState(() => _termoBusca = valor),
              ),
            ),
          const SizedBox(height: 8),
          Expanded(
            child: AsyncValueView(
              isLoading: _isLoading,
              errorMessage: _errorMessage,
              data: _votos,
              isEmpty: (lista) => lista.isEmpty,
              emptyMessage: 'Nenhum voto registrado para esta votação.',
              onRetry: _carregar,
              builder: (context, votosCarregados) {
                final filtrados = _filtrar(votosCarregados);
                if (filtrados.isEmpty) {
                  return Center(
                    child: Text(
                      'Nenhum deputado encontrado para "$_termoBusca".',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: filtrados.length,
                  itemBuilder: (context, index) =>
                      VotoListItem(voto: filtrados[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/api_exceptions.dart';
import '../../data/proposicoes_repository.dart';
import '../../models/proposicao.dart';
import '../../models/votacao.dart';
import '../../utils/date_formatting.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/tipo_proposicao_badge.dart';
import 'votacao_list_item.dart';

class ProposicaoDetailScreen extends StatefulWidget {
  const ProposicaoDetailScreen({super.key, required this.proposicao});

  final Proposicao proposicao;

  @override
  State<ProposicaoDetailScreen> createState() =>
      _ProposicaoDetailScreenState();
}

class _ProposicaoDetailScreenState extends State<ProposicaoDetailScreen> {
  late final ProposicoesRepository _repository;
  bool _isLoading = true;
  String? _errorMessage;
  List<Votacao>? _votacoes;

  @override
  void initState() {
    super.initState();
    _repository = context.read<ProposicoesRepository>();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final votacoes = await _repository.buscarVotacoes(
        widget.proposicao.id,
      );
      setState(() => _votacoes = votacoes);
    } on ApiException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'Ocorreu um erro inesperado: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final proposicao = widget.proposicao;
    return Scaffold(
      appBar: AppBar(title: Text(proposicao.identificacao)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TipoProposicaoBadge(sigla: proposicao.siglaTipo),
                        const SizedBox(width: 8),
                        Text(
                          proposicao.identificacao,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const Spacer(),
                        Text(
                          formatarData(proposicao.dataApresentacao),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.outline,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      proposicao.ementa,
                      style: Theme.of(context).textTheme.bodyMedium,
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
                'Votações',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: AsyncValueView(
              isLoading: _isLoading,
              errorMessage: _errorMessage,
              data: _votacoes,
              isEmpty: (lista) => lista.isEmpty,
              emptyMessage: 'Nenhuma votação registrada para esta proposição.',
              onRetry: _carregar,
              builder: (context, votacoes) => ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: votacoes.length,
                itemBuilder: (context, index) =>
                    VotacaoListItem(votacao: votacoes[index]),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

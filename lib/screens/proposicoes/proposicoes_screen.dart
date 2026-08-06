import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../config.dart';
import '../../data/proposicoes_repository.dart';
import '../../models/tipo_proposicao.dart';
import '../../widgets/async_value_view.dart';
import 'proposicao_list_item.dart';
import 'proposicoes_controller.dart';

class ProposicoesScreen extends StatelessWidget {
  const ProposicoesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProposicoesController(
        context.read<ProposicoesRepository>(),
      ),
      child: const _ProposicoesView(),
    );
  }
}

class _ProposicoesView extends StatefulWidget {
  const _ProposicoesView();

  @override
  State<_ProposicoesView> createState() => _ProposicoesViewState();
}

class _ProposicoesViewState extends State<_ProposicoesView> {
  final _anoController = TextEditingController(
    text: DateTime.now().year.toString(),
  );
  final _itensController = TextEditingController(
    text: AppConfig.defaultItensProposicoes.toString(),
  );
  TipoProposicao _tipo = TipoProposicao.pl;

  @override
  void dispose() {
    _anoController.dispose();
    _itensController.dispose();
    super.dispose();
  }

  void _buscar() {
    final ano = int.tryParse(_anoController.text) ?? DateTime.now().year;
    final itens = (int.tryParse(_itensController.text) ??
            AppConfig.defaultItensProposicoes)
        .clamp(1, AppConfig.maxItensProposicoes);

    context.read<ProposicoesController>().buscar(
      ano: ano,
      tipo: _tipo,
      itens: itens,
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<ProposicoesController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Projetos de Lei')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _anoController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Ano',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DropdownButtonFormField<TipoProposicao>(
                        value: _tipo,
                        decoration: const InputDecoration(
                          labelText: 'Tipo',
                          border: OutlineInputBorder(),
                        ),
                        items: TipoProposicao.values
                            .map(
                              (t) => DropdownMenuItem(
                                value: t,
                                child: Text(t.sigla),
                              ),
                            )
                            .toList(),
                        onChanged: (valor) {
                          if (valor != null) setState(() => _tipo = valor);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _itensController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(
                          labelText: 'Limite',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: controller.isLoading ? null : _buscar,
                    icon: const Icon(Icons.search),
                    label: const Text('Buscar'),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: AsyncValueView(
              isLoading: controller.isLoading,
              errorMessage: controller.errorMessage,
              data: controller.proposicoes,
              isEmpty: (lista) => lista.isEmpty,
              emptyMessage: controller.hasSearched
                  ? 'Nenhuma proposição encontrada para os filtros informados.'
                  : 'Informe os filtros acima e toque em Buscar.',
              onRetry: _buscar,
              builder: (context, proposicoes) => ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount:
                    proposicoes.length + (controller.hasNext ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= proposicoes.length) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: controller.isLoadingMore
                            ? const CircularProgressIndicator()
                            : OutlinedButton(
                                onPressed: controller.carregarMais,
                                child: const Text('Carregar mais'),
                              ),
                      ),
                    );
                  }
                  return ProposicaoListItem(proposicao: proposicoes[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

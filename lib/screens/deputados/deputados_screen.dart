import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/deputados_repository.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/search_field.dart';
import 'deputado_list_item.dart';
import 'deputados_controller.dart';

class DeputadosScreen extends StatelessWidget {
  const DeputadosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => DeputadosController(
        context.read<DeputadosRepository>(),
      ),
      child: const _DeputadosView(),
    );
  }
}

class _DeputadosView extends StatelessWidget {
  const _DeputadosView();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DeputadosController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Deputados')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SearchField(
              hintText: 'Buscar por nome',
              onChanged: controller.buscar,
            ),
          ),
          Expanded(
            child: AsyncValueView(
              isLoading: controller.isLoading,
              errorMessage: controller.errorMessage,
              data: controller.deputados,
              isEmpty: (lista) => lista.isEmpty,
              emptyMessage: 'Nenhum deputado encontrado.',
              onRetry: () => controller.buscar(controller.termoBusca),
              builder: (context, deputados) => ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: deputados.length + (controller.hasNext ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= deputados.length) {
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
                  return DeputadoListItem(deputado: deputados[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

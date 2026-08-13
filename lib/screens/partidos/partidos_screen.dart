import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/partidos_repository.dart';
import '../../widgets/async_value_view.dart';
import '../../widgets/search_field.dart';
import 'partido_list_item.dart';
import 'partidos_controller.dart';

class PartidosScreen extends StatelessWidget {
  const PartidosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PartidosController(
        context.read<PartidosRepository>(),
      ),
      child: const _PartidosView(),
    );
  }
}

class _PartidosView extends StatelessWidget {
  const _PartidosView();

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PartidosController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Partidos')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SearchField(
              hintText: 'Buscar por sigla',
              onChanged: controller.buscar,
            ),
          ),
          Expanded(
            child: AsyncValueView(
              isLoading: controller.isLoading,
              errorMessage: controller.errorMessage,
              data: controller.partidos,
              isEmpty: (lista) => lista.isEmpty,
              emptyMessage: 'Nenhum partido encontrado.',
              onRetry: () => controller.buscar(controller.termoBusca),
              builder: (context, partidos) => ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: partidos.length + (controller.hasNext ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= partidos.length) {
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
                  return PartidoListItem(partido: partidos[index]);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

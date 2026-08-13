import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/api_exceptions.dart';
import '../../data/deputado_detalhe_repository.dart';
import '../../models/frente.dart';
import '../../widgets/async_value_view.dart';

class FrentesTab extends StatefulWidget {
  const FrentesTab({super.key, required this.deputadoId});

  final int deputadoId;

  @override
  State<FrentesTab> createState() => _FrentesTabState();
}

class _FrentesTabState extends State<FrentesTab> {
  late final DeputadoDetalheRepository _repository;
  bool _isLoading = true;
  String? _errorMessage;
  List<Frente>? _frentes;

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
    });
    try {
      final frentes = await _repository.buscarFrentes(widget.deputadoId);
      setState(() => _frentes = frentes);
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
    return AsyncValueView(
      isLoading: _isLoading,
      errorMessage: _errorMessage,
      data: _frentes,
      isEmpty: (lista) => lista.isEmpty,
      emptyMessage: 'Nenhuma frente parlamentar registrada para este deputado.',
      onRetry: _carregar,
      builder: (context, frentes) => ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: frentes.length,
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.groups_outlined),
          title: Text(frentes[index].titulo),
        ),
      ),
    );
  }
}

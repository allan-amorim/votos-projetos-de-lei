import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/api_exceptions.dart';
import '../../data/despesas_ceap_repository.dart';
import '../../models/despesa.dart';
import '../../widgets/async_value_view.dart';
import 'despesa_list_item.dart';

class DespesasTab extends StatefulWidget {
  const DespesasTab({super.key, required this.deputadoId});

  final int deputadoId;

  @override
  State<DespesasTab> createState() => _DespesasTabState();
}

class _DespesasTabState extends State<DespesasTab> {
  static const _itensPorPagina = 20;

  late final DespesasCeapRepository _repository;
  late int _ano;

  bool _isLoading = true;
  String? _errorMessage;
  List<Despesa>? _todasDespesas;
  int _quantidadeExibida = _itensPorPagina;

  @override
  void initState() {
    super.initState();
    _ano = DateTime.now().year;
    _repository = context.read<DespesasCeapRepository>();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _quantidadeExibida = _itensPorPagina;
    });
    try {
      final despesas = await _repository.buscarDespesas(
        widget.deputadoId,
        ano: _ano,
      );
      setState(() => _todasDespesas = despesas);
    } on ApiException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'Ocorreu um erro inesperado: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _mudarAno(int? novoAno) {
    if (novoAno == null || novoAno == _ano) return;
    setState(() => _ano = novoAno);
    _carregar();
  }

  void _mostrarMais() {
    setState(() => _quantidadeExibida += _itensPorPagina);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Text('Ano:', style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(width: 12),
              DropdownButton<int>(
                value: _ano,
                items: [
                  for (
                    var ano = DateTime.now().year;
                    ano >= DespesasCeapRepository.primeiroAnoDisponivel;
                    ano--
                  )
                    DropdownMenuItem(value: ano, child: Text(ano.toString())),
                ],
                onChanged: _isLoading ? null : _mudarAno,
              ),
            ],
          ),
        ),
        Expanded(
          child: AsyncValueView(
            isLoading: _isLoading,
            errorMessage: _errorMessage,
            data: _todasDespesas,
            isEmpty: (lista) => lista.isEmpty,
            emptyMessage: 'Nenhuma despesa registrada para este deputado em $_ano.',
            onRetry: _carregar,
            builder: (context, todasDespesas) {
              final exibidas = todasDespesas.take(_quantidadeExibida).toList();
              final temMais = _quantidadeExibida < todasDespesas.length;
              return ListView.builder(
                padding: const EdgeInsets.only(bottom: 16),
                itemCount: exibidas.length + (temMais ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= exibidas.length) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: OutlinedButton(
                          onPressed: _mostrarMais,
                          child: const Text('Carregar mais'),
                        ),
                      ),
                    );
                  }
                  return DespesaListItem(despesa: exibidas[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../models/despesa.dart';
import '../../utils/currency_formatting.dart';
import '../../utils/date_formatting.dart';

class DespesaListItem extends StatelessWidget {
  const DespesaListItem({super.key, required this.despesa});

  final Despesa despesa;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(despesa.tipoDespesa),
      subtitle: Text(
        '${despesa.nomeFornecedor ?? 'Fornecedor não informado'} • ${formatarData(despesa.dataDocumento)}',
      ),
      trailing: Text(
        formatarMoeda(despesa.valorLiquido),
        style: Theme.of(
          context,
        ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../models/discurso.dart';
import '../../utils/date_formatting.dart';

class DiscursoListItem extends StatelessWidget {
  const DiscursoListItem({super.key, required this.discurso});

  final Discurso discurso;

  @override
  Widget build(BuildContext context) {
    final sumario = discurso.sumario;
    final transcricao = discurso.transcricao;
    final conteudoCompleto = (transcricao != null && transcricao.isNotEmpty)
        ? transcricao
        : sumario;

    return ExpansionTile(
      title: Text(
        (sumario != null && sumario.isNotEmpty) ? sumario : discurso.tipoDiscurso,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${discurso.tipoDiscurso} • ${formatarDataHora(discurso.dataHoraInicio)}',
      ),
      childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      expandedCrossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (conteudoCompleto != null && conteudoCompleto.isNotEmpty)
          SelectableText(conteudoCompleto)
        else
          const Text('Conteúdo completo não disponível para este discurso.'),
      ],
    );
  }
}

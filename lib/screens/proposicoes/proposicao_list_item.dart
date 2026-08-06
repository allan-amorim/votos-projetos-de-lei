import 'package:flutter/material.dart';

import '../../models/proposicao.dart';
import '../../utils/date_formatting.dart';
import '../../utils/string_extensions.dart';
import '../../widgets/tipo_proposicao_badge.dart';
import '../proposicao_detail/proposicao_detail_screen.dart';

class ProposicaoListItem extends StatelessWidget {
  const ProposicaoListItem({super.key, required this.proposicao});

  final Proposicao proposicao;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => ProposicaoDetailScreen(proposicao: proposicao),
          ),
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
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const Spacer(),
                  Text(
                    formatarData(proposicao.dataApresentacao),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                proposicao.ementa.truncar(180),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

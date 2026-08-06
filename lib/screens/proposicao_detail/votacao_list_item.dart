import 'package:flutter/material.dart';

import '../../models/votacao.dart';
import '../../utils/date_formatting.dart';
import '../../utils/string_extensions.dart';
import '../votacao_detail/votacao_detail_screen.dart';

class VotacaoListItem extends StatelessWidget {
  const VotacaoListItem({super.key, required this.votacao});

  final Votacao votacao;

  @override
  Widget build(BuildContext context) {
    final aprovacao = votacao.aprovacao;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => VotacaoDetailScreen(votacao: votacao),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      votacao.siglaOrgao,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ),
                  if (aprovacao != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: (aprovacao ? Colors.green : Colors.red)
                            .withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        aprovacao ? 'Aprovada' : 'Rejeitada',
                        style: Theme.of(context).textTheme.labelSmall
                            ?.copyWith(
                              color: aprovacao ? Colors.green : Colors.red,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                votacao.descricao.truncar(160),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 6),
              Text(
                formatarDataHora(votacao.data),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

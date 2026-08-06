import 'package:flutter/material.dart';

import '../models/tipo_voto.dart';

class TipoVotoBadge extends StatelessWidget {
  const TipoVotoBadge({super.key, required this.tipoVoto});

  final TipoVoto tipoVoto;

  @override
  Widget build(BuildContext context) {
    final cor = tipoVoto.color;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: cor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cor.withValues(alpha: 0.4)),
      ),
      child: Text(
        tipoVoto.label,
        style: Theme.of(
          context,
        ).textTheme.labelSmall?.copyWith(color: cor, fontWeight: FontWeight.w600),
      ),
    );
  }
}

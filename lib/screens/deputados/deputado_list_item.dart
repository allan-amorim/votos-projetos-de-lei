import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/deputado.dart';
import '../deputado_detail/deputado_detail_screen.dart';

class DeputadoListItem extends StatelessWidget {
  const DeputadoListItem({super.key, required this.deputado});

  final Deputado deputado;

  @override
  Widget build(BuildContext context) {
    final urlFoto = deputado.urlFoto;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => DeputadoDetailScreen(deputado: deputado),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: colorScheme.surfaceContainerHighest,
                backgroundImage: (urlFoto != null && urlFoto.isNotEmpty)
                    ? CachedNetworkImageProvider(urlFoto)
                    : null,
                child: (urlFoto == null || urlFoto.isEmpty)
                    ? Icon(Icons.person_outline, color: colorScheme.primary)
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deputado.nome,
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      deputado.partidoUf,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.outline,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}

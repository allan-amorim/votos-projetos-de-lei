import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/partido.dart';
import '../partido_detail/partido_detail_screen.dart';

class PartidoListItem extends StatelessWidget {
  const PartidoListItem({super.key, required this.partido});

  final Partido partido;

  @override
  Widget build(BuildContext context) {
    final urlLogo = partido.urlLogo;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => PartidoDetailScreen(partido: partido),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: colorScheme.surfaceContainerHighest,
                backgroundImage: (urlLogo != null && urlLogo.isNotEmpty)
                    ? CachedNetworkImageProvider(urlLogo)
                    : null,
                child: (urlLogo == null || urlLogo.isEmpty)
                    ? Icon(Icons.flag_outlined, color: colorScheme.primary)
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      partido.sigla,
                      style: Theme.of(context).textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      partido.nome,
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

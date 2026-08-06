import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/deputado.dart';

class DeputadoListItem extends StatelessWidget {
  const DeputadoListItem({super.key, required this.deputado});

  final Deputado deputado;

  @override
  Widget build(BuildContext context) {
    final urlFoto = deputado.urlFoto;

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        backgroundImage: (urlFoto != null && urlFoto.isNotEmpty)
            ? CachedNetworkImageProvider(urlFoto)
            : null,
        child: (urlFoto == null || urlFoto.isEmpty)
            ? const Icon(Icons.person_outline)
            : null,
      ),
      title: Text(deputado.nome),
      subtitle: Text(deputado.partidoUf),
    );
  }
}

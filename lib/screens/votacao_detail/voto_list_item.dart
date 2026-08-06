import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../models/voto.dart';
import '../../widgets/tipo_voto_badge.dart';

class VotoListItem extends StatelessWidget {
  const VotoListItem({super.key, required this.voto});

  final Voto voto;

  @override
  Widget build(BuildContext context) {
    final deputado = voto.deputado;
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
      trailing: TipoVotoBadge(tipoVoto: voto.tipoVoto),
    );
  }
}

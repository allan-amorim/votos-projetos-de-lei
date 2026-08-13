import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/api_exceptions.dart';
import '../../data/deputado_detalhe_repository.dart';
import '../../models/deputado.dart';
import '../../models/deputado_detalhe.dart';
import '../../utils/date_formatting.dart';
import '../../widgets/async_value_view.dart';

class PerfilTab extends StatefulWidget {
  const PerfilTab({super.key, required this.deputado});

  final Deputado deputado;

  @override
  State<PerfilTab> createState() => _PerfilTabState();
}

class _PerfilTabState extends State<PerfilTab> {
  late final DeputadoDetalheRepository _repository;
  bool _isLoading = true;
  String? _errorMessage;
  DeputadoDetalhe? _detalhe;

  @override
  void initState() {
    super.initState();
    _repository = context.read<DeputadoDetalheRepository>();
    _carregar();
  }

  Future<void> _carregar() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    try {
      final detalhe = await _repository.buscarDetalhe(widget.deputado.id);
      setState(() => _detalhe = detalhe);
    } on ApiException catch (e) {
      setState(() => _errorMessage = e.message);
    } catch (e) {
      setState(() => _errorMessage = 'Ocorreu um erro inesperado: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final urlFoto = widget.deputado.urlFoto;

    return AsyncValueView(
      isLoading: _isLoading,
      errorMessage: _errorMessage,
      data: _detalhe,
      onRetry: _carregar,
      builder: (context, detalhe) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest,
              backgroundImage: (urlFoto != null && urlFoto.isNotEmpty)
                  ? CachedNetworkImageProvider(urlFoto)
                  : null,
              child: (urlFoto == null || urlFoto.isEmpty)
                  ? const Icon(Icons.person_outline, size: 48)
                  : null,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            detalhe.nomeEleitoral.isNotEmpty
                ? detalhe.nomeEleitoral
                : widget.deputado.nome,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(
            detalhe.partidoUf,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Theme.of(context).colorScheme.outline),
          ),
          const SizedBox(height: 24),
          _InfoTile(icon: Icons.badge_outlined, label: 'Situação', value: detalhe.situacao),
          _InfoTile(
            icon: Icons.how_to_vote_outlined,
            label: 'Condição eleitoral',
            value: detalhe.condicaoEleitoral,
          ),
          _InfoTile(
            icon: Icons.cake_outlined,
            label: 'Nascimento',
            value: detalhe.dataNascimento == null && detalhe.naturalidade == null
                ? null
                : [
                    if (detalhe.dataNascimento != null)
                      formatarData(detalhe.dataNascimento),
                    if (detalhe.naturalidade != null) detalhe.naturalidade!,
                  ].join(' • '),
          ),
          _InfoTile(
            icon: Icons.school_outlined,
            label: 'Escolaridade',
            value: detalhe.escolaridade,
          ),
          _InfoTile(icon: Icons.email_outlined, label: 'E-mail', value: detalhe.email),
          if (!detalhe.gabinete.isEmpty)
            _InfoTile(
              icon: Icons.location_on_outlined,
              label: 'Gabinete',
              value: [
                if (detalhe.gabinete.predio != null) 'Prédio ${detalhe.gabinete.predio}',
                if (detalhe.gabinete.sala != null) 'Sala ${detalhe.gabinete.sala}',
                if (detalhe.gabinete.telefone != null) detalhe.gabinete.telefone!,
              ].join(' • '),
            ),
          if (detalhe.redeSocial.isNotEmpty)
            _InfoTile(
              icon: Icons.share_outlined,
              label: 'Redes sociais',
              value: detalhe.redeSocial.join('\n'),
            ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.icon, required this.label, this.value});

  final IconData icon;
  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    if (value == null || value!.trim().isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.outline),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.outline),
                ),
                Text(value!, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../widgets/coming_soon_view.dart';
import 'deputados/deputados_screen.dart';
import 'proposicoes/proposicoes_screen.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Radar do Congresso')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.account_balance,
                size: 56,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 12),
              Text(
                'Câmara dos Deputados - Dados Abertos',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                'Selecione uma opção:',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.outline,
                ),
              ),
              const SizedBox(height: 32),
              _MenuCard(
                icon: Icons.article_outlined,
                label: 'Projetos de Lei',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const ProposicoesScreen()),
                ),
              ),
              const SizedBox(height: 16),
              _MenuCard(
                icon: Icons.people_outline,
                label: 'Deputados',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const DeputadosScreen()),
                ),
              ),
              const SizedBox(height: 16),
              _MenuCard(
                icon: Icons.flag_outlined,
                label: 'Partidos',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const ComingSoonView(
                      titulo: 'Partidos',
                      icone: Icons.flag_outlined,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const _VersaoApp(),
            ],
          ),
        ),
      ),
    );
  }
}

class _VersaoApp extends StatelessWidget {
  const _VersaoApp();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PackageInfo>(
      future: PackageInfo.fromPlatform(),
      builder: (context, snapshot) {
        final info = snapshot.data;
        if (info == null) return const SizedBox.shrink();
        return Text(
          'Versão ${info.version}+${info.buildNumber}',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.outline,
          ),
        );
      },
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.icon, required this.label, required this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320,
      height: 64,
      child: FilledButton.tonalIcon(
        onPressed: onTap,
        icon: Icon(icon),
        label: Align(
          alignment: Alignment.centerLeft,
          child: Text(label, style: const TextStyle(fontSize: 16)),
        ),
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 20),
        ),
      ),
    );
  }
}

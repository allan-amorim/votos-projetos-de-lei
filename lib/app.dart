import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/camara_api_client.dart';
import 'data/deputado_detalhe_repository.dart';
import 'data/despesas_ceap_repository.dart';
import 'data/deputados_repository.dart';
import 'data/partidos_repository.dart';
import 'data/proposicoes_repository.dart';
import 'data/votacoes_repository.dart';
import 'screens/menu_screen.dart';

class RadarDoCongressoApp extends StatelessWidget {
  const RadarDoCongressoApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Azul institucional, próximo à identidade visual da Câmara dos Deputados.
    const corSemente = Color(0xFF1E4E9C);

    return MultiProvider(
      providers: [
        Provider<CamaraApiClient>(
          create: (_) => CamaraApiClient(),
          dispose: (_, client) => client.dispose(),
        ),
        Provider<ProposicoesRepository>(
          create: (context) =>
              ProposicoesRepository(context.read<CamaraApiClient>()),
        ),
        Provider<VotacoesRepository>(
          create: (context) =>
              VotacoesRepository(context.read<CamaraApiClient>()),
        ),
        Provider<DeputadosRepository>(
          create: (context) =>
              DeputadosRepository(context.read<CamaraApiClient>()),
        ),
        Provider<DeputadoDetalheRepository>(
          create: (context) =>
              DeputadoDetalheRepository(context.read<CamaraApiClient>()),
        ),
        Provider<PartidosRepository>(
          create: (context) =>
              PartidosRepository(context.read<CamaraApiClient>()),
        ),
        Provider<DespesasCeapRepository>(
          create: (_) => DespesasCeapRepository(),
        ),
      ],
      child: MaterialApp(
        title: 'Radar do Congresso',
        debugShowCheckedModeBanner: false,
        theme: _buildTheme(ColorScheme.fromSeed(seedColor: corSemente)),
        darkTheme: _buildTheme(
          ColorScheme.fromSeed(
            seedColor: corSemente,
            brightness: Brightness.dark,
          ),
        ),
        home: const MenuScreen(),
      ),
    );
  }

  ThemeData _buildTheme(ColorScheme colorScheme) {
    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 2,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        titleTextStyle: TextStyle(
          color: colorScheme.onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: colorScheme.surfaceContainerLow,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colorScheme.outlineVariant.withValues(alpha: 0.4)),
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: colorScheme.primary,
      ),
    );
  }
}

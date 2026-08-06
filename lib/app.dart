import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/camara_api_client.dart';
import 'data/deputados_repository.dart';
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
      ],
      child: MaterialApp(
        title: 'Radar do Congresso',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: corSemente),
          cardTheme: const CardThemeData(elevation: 0),
        ),
        darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: corSemente,
            brightness: Brightness.dark,
          ),
          cardTheme: const CardThemeData(elevation: 0),
        ),
        home: const MenuScreen(),
      ),
    );
  }
}

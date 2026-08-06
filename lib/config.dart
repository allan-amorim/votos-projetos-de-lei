class AppConfig {
  AppConfig._();

  static const String apiBaseUrl = 'https://dadosabertos.camara.leg.br/api/v2';
  static const Duration requestTimeout = Duration(seconds: 20);
  static const int defaultItensProposicoes = 15;
  static const int maxItensProposicoes = 100;
}

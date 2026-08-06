import 'package:flutter_test/flutter_test.dart';

import 'package:radar_congresso/app.dart';

void main() {
  testWidgets('Menu principal exibe as opções esperadas', (tester) async {
    await tester.pumpWidget(const RadarDoCongressoApp());
    await tester.pumpAndSettle();

    expect(find.text('Projetos de Lei'), findsOneWidget);
    expect(find.text('Deputados'), findsOneWidget);
    expect(find.text('Partidos'), findsOneWidget);
  });

  testWidgets('Tocar em Projetos de Lei navega para a tela de busca', (
    tester,
  ) async {
    await tester.pumpWidget(const RadarDoCongressoApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Projetos de Lei'));
    await tester.pumpAndSettle();

    expect(find.text('Buscar'), findsOneWidget);
  });
}

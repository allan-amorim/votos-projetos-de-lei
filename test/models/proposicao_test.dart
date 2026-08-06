import 'package:flutter_test/flutter_test.dart';
import 'package:radar_congresso/models/proposicao.dart';

void main() {
  test('parseia proposição a partir do JSON da API', () {
    final json = {
      'id': 2121442,
      'uri': 'https://dadosabertos.camara.leg.br/api/v2/proposicoes/2121442',
      'siglaTipo': 'PL',
      'codTipo': 139,
      'numero': 4089,
      'ano': 2023,
      'ementa': 'Dispõe sobre alguma coisa importante.',
      'dataApresentacao': '2023-08-15T10:00:00',
    };

    final proposicao = Proposicao.fromJson(json);

    expect(proposicao.id, 2121442);
    expect(proposicao.siglaTipo, 'PL');
    expect(proposicao.numero, 4089);
    expect(proposicao.ano, 2023);
    expect(proposicao.identificacao, 'PL 4089/2023');
    expect(proposicao.dataApresentacao, DateTime.parse('2023-08-15T10:00:00'));
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:radar_congresso/models/votacao.dart';

void main() {
  test('parseia votação com id composto e aprovação booleana', () {
    final json = {
      'id': '2196833-395',
      'uri': 'https://dadosabertos.camara.leg.br/api/v2/votacoes/2196833-395',
      'data': '2023-09-12',
      'dataHoraRegistro': '2023-09-12T16:45:00',
      'siglaOrgao': 'PLEN',
      'descricao': 'Aprovação do requerimento.',
      'aprovacao': 1,
    };

    final votacao = Votacao.fromJson(json);

    expect(votacao.id, '2196833-395');
    expect(votacao.siglaOrgao, 'PLEN');
    expect(votacao.aprovacao, true);
  });

  test('trata aprovacao nula como indefinida', () {
    final votacao = Votacao.fromJson({
      'id': '123-1',
      'siglaOrgao': 'CCJC',
      'descricao': 'Discussão',
      'aprovacao': null,
    });

    expect(votacao.aprovacao, isNull);
  });
}

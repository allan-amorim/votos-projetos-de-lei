import 'package:flutter_test/flutter_test.dart';
import 'package:radar_congresso/models/tipo_voto.dart';
import 'package:radar_congresso/models/voto.dart';

void main() {
  test('parseia voto com deputado aninhado em "deputado_" (underscore)', () {
    final json = {
      'tipoVoto': 'Sim',
      'dataRegistroVoto': '2023-05-10T14:32:00',
      'deputado_': {
        'id': 204379,
        'uri': 'https://dadosabertos.camara.leg.br/api/v2/deputados/204379',
        'nome': 'Fulano da Silva',
        'siglaPartido': 'PT',
        'uriPartido': 'https://dadosabertos.camara.leg.br/api/v2/partidos/1',
        'siglaUf': 'SP',
        'idLegislatura': 57,
        'urlFoto':
            'https://www.camara.leg.br/internet/deputado/bandep/204379.jpg',
        'email': 'dep.fulanodasilva@camara.leg.br',
      },
    };

    final voto = Voto.fromJson(json);

    expect(voto.tipoVoto, TipoVoto.sim);
    expect(voto.deputado.id, 204379);
    expect(voto.deputado.nome, 'Fulano da Silva');
    expect(voto.deputado.siglaPartido, 'PT');
    expect(voto.deputado.siglaUf, 'SP');
    expect(voto.deputado.partidoUf, 'PT-SP');
  });

  test('normaliza tipos de voto com acento e caixa variados', () {
    expect(TipoVoto.fromApiString('Não'), TipoVoto.nao);
    expect(TipoVoto.fromApiString('Abstenção'), TipoVoto.abstencao);
    expect(TipoVoto.fromApiString('Obstrução'), TipoVoto.obstrucao);
    expect(TipoVoto.fromApiString('valor-desconhecido'), TipoVoto.naoInformado);
  });
}

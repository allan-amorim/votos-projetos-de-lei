import 'dart:convert';
import 'dart:io';

import 'package:archive/archive.dart';
import 'package:csv/csv.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../models/despesa.dart';
import 'api_exceptions.dart';

/// Busca despesas de cota parlamentar (CEAP) a partir do CSV consolidado por
/// ano que a Câmara publica em `camara.leg.br/cotas/Ano-{ano}.csv.zip`.
///
/// Existe um endpoint REST oficial (`/deputados/{id}/despesas`) para o mesmo
/// dado, mas ele está retornando sempre vazio (falha no backend da Câmara,
/// não algo que dependa da nossa consulta) — por isso usamos esta fonte
/// alternativa, que é a mesma base de dados em formato de arquivo aberto.
class DespesasCeapRepository {
  static const _baseUrl = 'https://www.camara.leg.br/cotas';

  /// Primeiro ano com CSV de cota parlamentar disponível publicamente.
  static const primeiroAnoDisponivel = 2009;

  final Map<int, Future<File>> _arquivosEmAndamento = {};

  Future<List<Despesa>> buscarDespesas(int deputadoId, {required int ano}) async {
    final arquivo = await _arquivoCsv(ano);
    final idTexto = deputadoId.toString();
    final despesas = <Despesa>[];

    // O CSV da Câmara usa apenas "\n" como quebra de linha; o pacote csv
    // procura pelo eol configurado caractere a caractere, então o padrão
    // "\r\n" nunca casa e o arquivo inteiro seria lido como uma única linha.
    final linhas = arquivo
        .openRead()
        .transform(utf8.decoder)
        .transform(
          const CsvToListConverter(
            fieldDelimiter: ';',
            eol: '\n',
            shouldParseNumbers: false,
          ),
        );

    var primeiraLinha = true;
    await for (final linha in linhas) {
      if (primeiraLinha) {
        primeiraLinha = false;
        continue;
      }
      if (linha.length < 20) continue;
      if (linha[2].toString() != idTexto) continue;
      despesas.add(Despesa.fromCsvRow(linha));
    }

    despesas.sort((a, b) {
      final dataA = a.dataDocumento;
      final dataB = b.dataDocumento;
      if (dataA == null || dataB == null) return 0;
      return dataB.compareTo(dataA);
    });
    return despesas;
  }

  Future<File> _arquivoCsv(int ano) {
    return _arquivosEmAndamento.putIfAbsent(ano, () => _baixarOuUsarCache(ano));
  }

  Future<File> _baixarOuUsarCache(int ano) async {
    final diretorioSuporte = await getApplicationSupportDirectory();
    final arquivo = File(
      '${diretorioSuporte.path}/despesas_ceap/Ano-$ano.csv',
    );
    if (await arquivo.exists()) return arquivo;

    final http.Response resposta;
    try {
      resposta = await http
          .get(Uri.parse('$_baseUrl/Ano-$ano.csv.zip'))
          .timeout(const Duration(seconds: 60));
    } on SocketException {
      throw const NetworkException();
    } on HttpException {
      throw const NetworkException();
    }

    if (resposta.statusCode == 404) {
      throw const NotFoundException();
    }
    if (resposta.statusCode != 200) {
      throw UnexpectedApiException(resposta.statusCode);
    }

    final arquivoZip = ZipDecoder().decodeBytes(resposta.bodyBytes);
    final entradaCsv = arquivoZip.files.firstWhere((f) => f.isFile);

    await arquivo.parent.create(recursive: true);
    await arquivo.writeAsBytes(entradaCsv.content as List<int>);
    return arquivo;
  }
}

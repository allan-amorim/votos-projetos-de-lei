import 'gabinete.dart';

class DeputadoDetalhe {
  DeputadoDetalhe({
    required this.id,
    required this.nomeEleitoral,
    required this.siglaPartido,
    required this.siglaUf,
    required this.gabinete,
    this.urlFoto,
    this.email,
    this.situacao,
    this.condicaoEleitoral,
    this.dataNascimento,
    this.municipioNascimento,
    this.ufNascimento,
    this.escolaridade,
    this.redeSocial = const [],
  });

  final int id;
  final String nomeEleitoral;
  final String siglaPartido;
  final String siglaUf;
  final Gabinete gabinete;
  final String? urlFoto;
  final String? email;
  final String? situacao;
  final String? condicaoEleitoral;
  final DateTime? dataNascimento;
  final String? municipioNascimento;
  final String? ufNascimento;
  final String? escolaridade;
  final List<String> redeSocial;

  String get partidoUf {
    final partes = [
      if (siglaPartido.isNotEmpty) siglaPartido,
      if (siglaUf.isNotEmpty) siglaUf,
    ];
    return partes.join('-');
  }

  String? get naturalidade {
    final partes = [
      if ((municipioNascimento ?? '').isNotEmpty) municipioNascimento!,
      if ((ufNascimento ?? '').isNotEmpty) ufNascimento!,
    ];
    return partes.isEmpty ? null : partes.join('-');
  }

  factory DeputadoDetalhe.fromJson(Map<String, dynamic> json) {
    final ultimoStatus =
        json['ultimoStatus'] as Map<String, dynamic>? ?? const {};
    return DeputadoDetalhe(
      id: (json['id'] as num).toInt(),
      nomeEleitoral:
          ultimoStatus['nomeEleitoral'] as String? ??
          ultimoStatus['nome'] as String? ??
          '',
      siglaPartido: ultimoStatus['siglaPartido'] as String? ?? '',
      siglaUf: ultimoStatus['siglaUf'] as String? ?? '',
      gabinete: Gabinete.fromJson(
        ultimoStatus['gabinete'] as Map<String, dynamic>?,
      ),
      urlFoto: ultimoStatus['urlFoto'] as String?,
      email: ultimoStatus['email'] as String?,
      situacao: ultimoStatus['situacao'] as String?,
      condicaoEleitoral: ultimoStatus['condicaoEleitoral'] as String?,
      dataNascimento: DateTime.tryParse(
        json['dataNascimento'] as String? ?? '',
      ),
      municipioNascimento: json['municipioNascimento'] as String?,
      ufNascimento: json['ufNascimento'] as String?,
      escolaridade: json['escolaridade'] as String?,
      redeSocial: (json['redeSocial'] as List? ?? const [])
          .whereType<String>()
          .where((url) => url.isNotEmpty)
          .toList(),
    );
  }
}

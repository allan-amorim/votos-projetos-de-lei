class Despesa {
  Despesa({
    required this.tipoDespesa,
    required this.valorLiquido,
    this.dataDocumento,
    this.nomeFornecedor,
  });

  final String tipoDespesa;
  final double valorLiquido;
  final DateTime? dataDocumento;
  final String? nomeFornecedor;

  factory Despesa.fromJson(Map<String, dynamic> json) {
    return Despesa(
      tipoDespesa: json['tipoDespesa'] as String? ?? 'Despesa',
      valorLiquido: (json['valorLiquido'] as num?)?.toDouble() ?? 0,
      dataDocumento: DateTime.tryParse(
        json['dataDocumento'] as String? ?? '',
      ),
      nomeFornecedor: json['nomeFornecedor'] as String?,
    );
  }

  /// Monta uma [Despesa] a partir de uma linha do CSV consolidado de cota
  /// parlamentar (CEAP) publicado em `camara.leg.br/cotas/Ano-{ano}.csv.zip`.
  /// Colunas (0-indexadas): 9=txtDescricao, 12=txtFornecedor, 16=datEmissao,
  /// 19=vlrLiquido.
  factory Despesa.fromCsvRow(List<dynamic> row) {
    double valor = 0;
    final valorTexto = row[19].toString().replaceAll(',', '.');
    valor = double.tryParse(valorTexto) ?? 0;

    return Despesa(
      tipoDespesa: row[9].toString().trim().isEmpty
          ? 'Despesa'
          : row[9].toString().trim(),
      valorLiquido: valor,
      dataDocumento: DateTime.tryParse(row[16].toString()),
      nomeFornecedor: row[12].toString().trim().isEmpty
          ? null
          : row[12].toString().trim(),
    );
  }
}

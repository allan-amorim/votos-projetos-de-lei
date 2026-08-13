class Discurso {
  Discurso({
    required this.tipoDiscurso,
    this.dataHoraInicio,
    this.sumario,
    this.transcricao,
  });

  final String tipoDiscurso;
  final DateTime? dataHoraInicio;
  final String? sumario;
  final String? transcricao;

  factory Discurso.fromJson(Map<String, dynamic> json) {
    return Discurso(
      tipoDiscurso: json['tipoDiscurso'] as String? ?? 'Discurso',
      dataHoraInicio: DateTime.tryParse(
        json['dataHoraInicio'] as String? ?? '',
      ),
      sumario: json['sumario'] as String?,
      transcricao: json['transcricao'] as String?,
    );
  }
}

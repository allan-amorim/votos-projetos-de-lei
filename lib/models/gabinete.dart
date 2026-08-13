class Gabinete {
  Gabinete({this.predio, this.sala, this.telefone, this.email});

  final String? predio;
  final String? sala;
  final String? telefone;
  final String? email;

  bool get isEmpty =>
      predio == null && sala == null && telefone == null && email == null;

  factory Gabinete.fromJson(Map<String, dynamic>? json) {
    if (json == null) return Gabinete();
    String? asString(dynamic valor) {
      final texto = valor?.toString().trim();
      return (texto == null || texto.isEmpty) ? null : texto;
    }

    return Gabinete(
      predio: asString(json['predio']),
      sala: asString(json['sala']),
      telefone: asString(json['telefone']),
      email: asString(json['email']),
    );
  }
}

import '../models/tipo_voto.dart';
import '../models/voto.dart';

class VoteTally {
  VoteTally(this.counts);

  final Map<TipoVoto, int> counts;

  int get total => counts.values.fold(0, (a, b) => a + b);

  factory VoteTally.fromVotos(List<Voto> votos) {
    final counts = <TipoVoto, int>{};
    for (final voto in votos) {
      counts[voto.tipoVoto] = (counts[voto.tipoVoto] ?? 0) + 1;
    }
    return VoteTally(counts);
  }
}

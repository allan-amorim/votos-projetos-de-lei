import 'package:flutter/material.dart';

enum TipoVoto {
  sim,
  nao,
  abstencao,
  obstrucao,
  artigo17,
  liberado,
  naoInformado;

  static TipoVoto fromApiString(String? valor) {
    final normalizado = _normalizar(valor ?? '');
    switch (normalizado) {
      case 'sim':
        return TipoVoto.sim;
      case 'nao':
        return TipoVoto.nao;
      case 'abstencao':
        return TipoVoto.abstencao;
      case 'obstrucao':
        return TipoVoto.obstrucao;
      case 'artigo17':
        return TipoVoto.artigo17;
      case 'liberado':
        return TipoVoto.liberado;
      default:
        return TipoVoto.naoInformado;
    }
  }

  static const _mapaAcentos = {
    'á': 'a', 'à': 'a', 'â': 'a', 'ã': 'a',
    'é': 'e', 'è': 'e', 'ê': 'e',
    'í': 'i', 'ì': 'i', 'î': 'i',
    'ó': 'o', 'ò': 'o', 'ô': 'o', 'õ': 'o',
    'ú': 'u', 'ù': 'u', 'û': 'u',
    'ç': 'c',
  };

  static String _normalizar(String valor) {
    final buffer = StringBuffer();
    for (final char in valor.toLowerCase().split('')) {
      buffer.write(_mapaAcentos[char] ?? char);
    }
    return buffer.toString().replaceAll(RegExp(r'[^a-z0-9]'), '');
  }
}

extension TipoVotoDisplay on TipoVoto {
  String get label {
    switch (this) {
      case TipoVoto.sim:
        return 'Sim';
      case TipoVoto.nao:
        return 'Não';
      case TipoVoto.abstencao:
        return 'Abstenção';
      case TipoVoto.obstrucao:
        return 'Obstrução';
      case TipoVoto.artigo17:
        return 'Art. 17';
      case TipoVoto.liberado:
        return 'Liberado';
      case TipoVoto.naoInformado:
        return 'Não informado';
    }
  }

  Color get color {
    switch (this) {
      case TipoVoto.sim:
        return Colors.green;
      case TipoVoto.nao:
        return Colors.red;
      case TipoVoto.abstencao:
        return Colors.amber.shade800;
      case TipoVoto.obstrucao:
        return Colors.deepOrange;
      case TipoVoto.artigo17:
      case TipoVoto.liberado:
        return Colors.blueGrey;
      case TipoVoto.naoInformado:
        return Colors.grey;
    }
  }
}

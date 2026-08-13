import 'package:intl/intl.dart';

final _moedaFormatter = NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

String formatarMoeda(double valor) => _moedaFormatter.format(valor);

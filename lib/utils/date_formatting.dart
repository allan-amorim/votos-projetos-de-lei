import 'package:intl/intl.dart';

final _dataFormatter = DateFormat('dd/MM/yyyy', 'pt_BR');
final _dataHoraFormatter = DateFormat('dd/MM/yyyy HH:mm', 'pt_BR');

String formatarData(DateTime? data) {
  if (data == null) return '—';
  return _dataFormatter.format(data);
}

String formatarDataHora(DateTime? data) {
  if (data == null) return '—';
  return _dataHoraFormatter.format(data);
}

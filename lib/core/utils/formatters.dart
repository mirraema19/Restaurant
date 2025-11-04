import 'package.intl/intl.dart';

class Formatters {
  // Formato para moneda (ej. $1,250.50)
  static final currency = NumberFormat.currency(locale: 'es_MX', symbol: '\$');
  
  // Formato para fecha legible (ej. lunes, 28 de octubre, 2024)
  static final fullDate = DateFormat('EEEE d \'de\' MMMM, yyyy', 'es_MX');

  // Formato para fecha corta (ej. lun, 28 oct)
  static final shortDate = DateFormat('EEE, d MMM', 'es_MX');
  
  // Formato para hora (ej. 8:30 PM)
  static final time = DateFormat('h:mm a', 'es_MX');
}
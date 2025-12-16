import 'package:intl/intl.dart';

class Currency {
  static final _php = NumberFormat.currency(locale: 'en_PH', symbol: '₱');

  static String format(num value) => _php.format(value);
}

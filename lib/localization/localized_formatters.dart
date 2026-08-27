import 'package:intl/intl.dart';

abstract final class RoluLocalizedFormatters {
  RoluLocalizedFormatters._();

  static String date(DateTime value, String locale) {
    return DateFormat.yMMMd(locale).format(value);
  }

  static String time(DateTime value, String locale, {required bool use24Hour}) {
    final format = use24Hour ? DateFormat.Hm(locale) : DateFormat.jm(locale);
    return format.format(value);
  }

  static String compactNumber(num value, String locale) {
    return NumberFormat.compact(locale: locale).format(value);
  }

  static String currency({
    required num value,
    required String locale,
    required String currencyCode,
  }) {
    return NumberFormat.currency(
      locale: locale,
      name: currencyCode,
    ).format(value);
  }
}

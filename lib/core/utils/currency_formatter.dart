import 'package:intl/intl.dart';

/// CurrencyFormatter handles formatting numbers into currency strings.
///
/// We encapsulate this logic here so that if the locale or currency symbol
/// changes in the future, we only need to update it in one place.
class CurrencyFormatter {
  /// Formats a double value to a standard USD format (e.g. $1,234.56)
  ///
  /// Example:
  /// `CurrencyFormatter.format(1234.5)` returns `"$1,234.50"`
  static String format(double amount) {
    // We use intl package's NumberFormat for robust localization support.
    final formatter = NumberFormat.currency(
      symbol: '\$', // Hardcoding USD for simplicity in this portfolio app
      decimalDigits: 2,
    );

    return formatter.format(amount);
  }
}

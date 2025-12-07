import 'package:intl/intl.dart';

/// Currency formatting utilities
class CurrencyFormatter {
  static final NumberFormat _currencyFormat = NumberFormat.currency(
    symbol: '\$',
    decimalDigits: 2,
  );

  /// Format amount as currency
  static String format(double amount, {String? currencyCode}) {
    if (currencyCode != null) {
      return NumberFormat.currency(
        symbol: _getCurrencySymbol(currencyCode),
        decimalDigits: 2,
      ).format(amount);
    }
    return _currencyFormat.format(amount);
  }

  /// Format amount without currency symbol (for display in lists)
  static String formatCompact(double amount) {
    if (amount >= 1000000) {
      return '${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toStringAsFixed(2);
  }

  /// Get currency symbol for currency code
  static String _getCurrencySymbol(String currencyCode) {
    switch (currencyCode.toUpperCase()) {
      case 'USD':
        return '\$';
      case 'EUR':
        return '€';
      case 'GBP':
        return '£';
      case 'JPY':
        return '¥';
      case 'INR':
        return '₹';
      default:
        return currencyCode;
    }
  }

  /// Parse currency string to double
  static double? parse(String value) {
    // Remove currency symbols and commas
    final cleaned = value.replaceAll(RegExp(r'[^\d.-]'), '');
    return double.tryParse(cleaned);
  }
}


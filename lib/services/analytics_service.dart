import '../domain/entities/transaction.dart';

/// Analytics service for calculating transaction statistics
class AnalyticsService {
  /// Calculate analytics for a list of transactions
  static Map<String, dynamic> calculateAnalytics(List<Transaction> transactions) {
    double totalIncome = 0;
    double totalExpense = 0;
    final categoryBreakdown = <String, double>{};
    final dailyBreakdown = <String, Map<String, double>>{};

    for (final transaction in transactions) {
      final dateKey = _formatDateKey(transaction.date);

      if (transaction.type == TransactionType.income) {
        totalIncome += transaction.amount;
        dailyBreakdown.putIfAbsent(dateKey, () => {'income': 0, 'expense': 0});
        dailyBreakdown[dateKey]!['income'] =
            (dailyBreakdown[dateKey]!['income'] ?? 0) + transaction.amount;
      } else {
        totalExpense += transaction.amount;
        categoryBreakdown[transaction.categoryName] =
            (categoryBreakdown[transaction.categoryName] ?? 0) +
                transaction.amount;
        dailyBreakdown.putIfAbsent(dateKey, () => {'income': 0, 'expense': 0});
        dailyBreakdown[dateKey]!['expense'] =
            (dailyBreakdown[dateKey]!['expense'] ?? 0) + transaction.amount;
      }
    }

    return {
      'totalIncome': totalIncome,
      'totalExpense': totalExpense,
      'netBalance': totalIncome - totalExpense,
      'categoryBreakdown': categoryBreakdown,
      'dailyBreakdown': dailyBreakdown,
      'transactionCount': transactions.length,
    };
  }

  /// Calculate analytics for a specific date range
  static Map<String, dynamic> calculateDateRangeAnalytics(
    List<Transaction> transactions,
    DateTime startDate,
    DateTime endDate,
  ) {
    final filtered = transactions.where((t) {
      return t.date.isAfter(startDate.subtract(const Duration(days: 1))) &&
          t.date.isBefore(endDate.add(const Duration(days: 1)));
    }).toList();

    return calculateAnalytics(filtered);
  }

  /// Group transactions by period (daily, weekly, monthly, yearly)
  static Map<String, List<Transaction>> groupByPeriod(
    List<Transaction> transactions,
    String period,
  ) {
    final grouped = <String, List<Transaction>>{};

    for (final transaction in transactions) {
      String key;
      switch (period) {
        case 'daily':
          key = _formatDateKey(transaction.date);
          break;
        case 'weekly':
          key = _formatWeekKey(transaction.date);
          break;
        case 'monthly':
          key = _formatMonthKey(transaction.date);
          break;
        case 'yearly':
          key = _formatYearKey(transaction.date);
          break;
        default:
          key = _formatDateKey(transaction.date);
      }

      grouped.putIfAbsent(key, () => []);
      grouped[key]!.add(transaction);
    }

    return grouped;
  }

  static String _formatDateKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  static String _formatWeekKey(DateTime date) {
    final weekStart = date.subtract(Duration(days: date.weekday - 1));
    return '${weekStart.year}-W${_getWeekNumber(weekStart)}';
  }

  static String _formatMonthKey(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}';
  }

  static String _formatYearKey(DateTime date) {
    return date.year.toString();
  }

  static int _getWeekNumber(DateTime date) {
    final firstDay = DateTime(date.year, 1, 1);
    final daysSinceFirstDay = date.difference(firstDay).inDays;
    return ((daysSinceFirstDay + firstDay.weekday) / 7).ceil();
  }
}


import '../../core/error/failures.dart';
import '../entities/transaction.dart';

/// Transaction repository interface
abstract class TransactionRepositoryInterface {
  /// Get all transactions for a user
  Future<({Failure? failure, List<Transaction>? transactions})> getTransactions(
    String userId, {
    DateTime? startDate,
    DateTime? endDate,
    TransactionType? type,
    String? categoryId,
  });

  /// Get transaction by ID
  Future<({Failure? failure, Transaction? transaction})> getTransactionById(
    String userId,
    String transactionId,
  );

  /// Create a new transaction
  Future<({Failure? failure, Transaction? transaction})> createTransaction(Transaction transaction);

  /// Update an existing transaction
  Future<({Failure? failure, Transaction? transaction})> updateTransaction(Transaction transaction);

  /// Delete a transaction
  Future<Failure?> deleteTransaction(
    String userId,
    String transactionId,
  );

  /// Get transaction analytics
  Future<({Failure? failure, Map<String, dynamic>? analytics})> getAnalytics(
    String userId, {
    required DateTime startDate,
    required DateTime endDate,
  });

  /// Stream of transactions for real-time updates
  Stream<List<Transaction>> transactionsStream(
    String userId, {
    DateTime? startDate,
    DateTime? endDate,
    TransactionType? type,
    String? categoryId,
  });
}


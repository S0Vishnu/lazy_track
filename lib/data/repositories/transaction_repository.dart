import '../../core/error/failures.dart';
import '../../core/error/exceptions.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository_interface.dart';
import '../datasources/remote/firestore_transaction_datasource.dart';

/// Transaction repository implementation
class TransactionRepository implements TransactionRepositoryInterface {
  final FirestoreTransactionDatasource _remoteDatasource;

  TransactionRepository({
    required FirestoreTransactionDatasource remoteDatasource,
  }) : _remoteDatasource = remoteDatasource;

  @override
  Future<({Failure? failure, List<Transaction>? transactions})> getTransactions(
    String userId, {
    DateTime? startDate,
    DateTime? endDate,
    TransactionType? type,
    String? categoryId,
  }) async {
    try {
      final transactions = await _remoteDatasource.getTransactions(
        userId,
        startDate: startDate,
        endDate: endDate,
        type: type,
        categoryId: categoryId,
      );
      return (failure: null, transactions: transactions);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), transactions: null);
    }
  }

  @override
  Future<({Failure? failure, Transaction? transaction})> getTransactionById(
    String userId,
    String transactionId,
  ) async {
    try {
      final transaction = await _remoteDatasource.getTransactionById(userId, transactionId);
      return (failure: null, transaction: transaction);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), transaction: null);
    }
  }

  @override
  Future<({Failure? failure, Transaction? transaction})> createTransaction(Transaction transaction) async {
    try {
      final created = await _remoteDatasource.createTransaction(transaction);
      return (failure: null, transaction: created);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), transaction: null);
    }
  }

  @override
  Future<({Failure? failure, Transaction? transaction})> updateTransaction(Transaction transaction) async {
    try {
      final updated = await _remoteDatasource.updateTransaction(transaction);
      return (failure: null, transaction: updated);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), transaction: null);
    }
  }

  @override
  Future<Failure?> deleteTransaction(String userId, String transactionId) async {
    try {
      await _remoteDatasource.deleteTransaction(userId, transactionId);
      return null;
    } catch (e) {
      return _mapExceptionToFailure(e);
    }
  }

  @override
  Future<({Failure? failure, Map<String, dynamic>? analytics})> getAnalytics(
    String userId, {
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final analytics = await _remoteDatasource.getAnalytics(
        userId,
        startDate: startDate,
        endDate: endDate,
      );
      return (failure: null, analytics: analytics);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), analytics: null);
    }
  }

  @override
  Stream<List<Transaction>> transactionsStream(
    String userId, {
    DateTime? startDate,
    DateTime? endDate,
    TransactionType? type,
    String? categoryId,
  }) {
    return _remoteDatasource.transactionsStream(
      userId,
      startDate: startDate,
      endDate: endDate,
      type: type,
      categoryId: categoryId,
    );
  }

  Failure _mapExceptionToFailure(dynamic exception) {
    if (exception is NetworkException) {
      return NetworkFailure(exception.message);
    }
    if (exception is DataException) {
      return DataFailure(exception.message);
    }
    return DataFailure(exception.toString());
  }
}


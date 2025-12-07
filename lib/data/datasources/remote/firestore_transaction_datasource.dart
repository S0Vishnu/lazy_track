import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/error/exceptions.dart';
import '../../../domain/entities/transaction.dart' as domain;
import '../../models/transaction_model.dart';

/// Firestore datasource for transactions
class FirestoreTransactionDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get all transactions for a user with optional filters
  Future<List<domain.Transaction>> getTransactions(
    String userId, {
    DateTime? startDate,
    DateTime? endDate,
    domain.TransactionType? type,
    String? categoryId,
  }) async {
    try {
      Query query = _firestore
          .collection('users')
          .doc(userId)
          .collection('transactions')
          .orderBy('date', descending: true);

      if (startDate != null) {
        query = query.where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate));
      }
      if (endDate != null) {
        query = query.where('date', isLessThanOrEqualTo: Timestamp.fromDate(endDate));
      }
      if (type != null) {
        query = query.where('type', isEqualTo: type.name);
      }
      if (categoryId != null) {
        query = query.where('categoryId', isEqualTo: categoryId);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => TransactionModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw DataException('Failed to fetch transactions: ${e.toString()}');
    }
  }

  /// Get transaction by ID
  Future<domain.Transaction> getTransactionById(String userId, String transactionId) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('transactions')
          .doc(transactionId)
          .get();

      if (!doc.exists) {
        throw const NotFoundException('Transaction');
      }

      return TransactionModel.fromFirestore(doc);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw DataException('Failed to fetch transaction: ${e.toString()}');
    }
  }

  /// Create a new transaction
  Future<domain.Transaction> createTransaction(domain.Transaction transaction) async {
    try {
      final transactionModel = TransactionModel.fromEntity(transaction);
      final docRef = _firestore
          .collection('users')
          .doc(transaction.userId)
          .collection('transactions')
          .doc(transaction.id);

      await docRef.set(transactionModel.toFirestore());
      return transactionModel;
    } catch (e) {
      throw DataException('Failed to create transaction: ${e.toString()}');
    }
  }

  /// Update an existing transaction
  Future<domain.Transaction> updateTransaction(domain.Transaction transaction) async {
    try {
      final transactionModel = TransactionModel.fromEntity(transaction);
      final docRef = _firestore
          .collection('users')
          .doc(transaction.userId)
          .collection('transactions')
          .doc(transaction.id);

      await docRef.update(transactionModel.toFirestore());
      return transactionModel;
    } catch (e) {
      throw DataException('Failed to update transaction: ${e.toString()}');
    }
  }

  /// Delete a transaction
  Future<void> deleteTransaction(String userId, String transactionId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('transactions')
          .doc(transactionId)
          .delete();
    } catch (e) {
      throw DataException('Failed to delete transaction: ${e.toString()}');
    }
  }

  /// Get transaction analytics
  Future<Map<String, dynamic>> getAnalytics(
    String userId, {
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    try {
      final transactions = await getTransactions(
        userId,
        startDate: startDate,
        endDate: endDate,
      );

      double totalIncome = 0;
      double totalExpense = 0;
      final categoryBreakdown = <String, double>{};

      for (final transaction in transactions) {
        if (transaction.type == domain.TransactionType.income) {
          totalIncome += transaction.amount;
        } else {
          totalExpense += transaction.amount;
          categoryBreakdown[transaction.categoryName] =
              (categoryBreakdown[transaction.categoryName] ?? 0) + transaction.amount;
        }
      }

      return {
        'totalIncome': totalIncome,
        'totalExpense': totalExpense,
        'netBalance': totalIncome - totalExpense,
        'categoryBreakdown': categoryBreakdown,
        'transactionCount': transactions.length,
      };
    } catch (e) {
      throw DataException('Failed to calculate analytics: ${e.toString()}');
    }
  }

  /// Stream of transactions for real-time updates
  Stream<List<domain.Transaction>> transactionsStream(
    String userId, {
    DateTime? startDate,
    DateTime? endDate,
    domain.TransactionType? type,
    String? categoryId,
  }) {
    Query query = _firestore
        .collection('users')
        .doc(userId)
        .collection('transactions')
        .orderBy('date', descending: true);

    if (startDate != null) {
      query = query.where('date', isGreaterThanOrEqualTo: Timestamp.fromDate(startDate));
    }
    if (endDate != null) {
      query = query.where('date', isLessThanOrEqualTo: Timestamp.fromDate(endDate));
    }
    if (type != null) {
      query = query.where('type', isEqualTo: type.name);
    }
    if (categoryId != null) {
      query = query.where('categoryId', isEqualTo: categoryId);
    }

    return query.snapshots().map((snapshot) => snapshot.docs
        .map((doc) => TransactionModel.fromFirestore(doc))
        .toList());
  }
}


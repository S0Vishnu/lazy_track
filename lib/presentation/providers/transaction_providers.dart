import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/remote/firestore_transaction_datasource.dart';
import '../../data/repositories/transaction_repository.dart';
import '../../domain/entities/transaction.dart';

/// Transaction repository provider
final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepository(
    remoteDatasource: FirestoreTransactionDatasource(),
  );
});

/// Transactions stream provider
final transactionsStreamProvider = StreamProvider.family<List<Transaction>, TransactionFilter>((ref, filter) {
  final repository = ref.watch(transactionRepositoryProvider);
  return repository.transactionsStream(
    filter.userId,
    startDate: filter.startDate,
    endDate: filter.endDate,
    type: filter.type,
    categoryId: filter.categoryId,
  );
});

/// Transaction filter class
class TransactionFilter {
  final String userId;
  final DateTime? startDate;
  final DateTime? endDate;
  final TransactionType? type;
  final String? categoryId;

  TransactionFilter({
    required this.userId,
    this.startDate,
    this.endDate,
    this.type,
    this.categoryId,
  });
}


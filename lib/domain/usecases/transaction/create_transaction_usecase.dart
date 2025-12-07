import '../../repositories/transaction_repository_interface.dart';
import '../../entities/transaction.dart';

/// Use case for creating a transaction
class CreateTransactionUseCase {
  final TransactionRepositoryInterface repository;

  CreateTransactionUseCase(this.repository);

  Future<({String? error, Transaction? transaction})> call(Transaction transaction) async {
    final result = await repository.createTransaction(transaction);

    if (result.failure != null) {
      return (error: result.failure!.message, transaction: null);
    }

    return (error: null, transaction: result.transaction);
  }
}


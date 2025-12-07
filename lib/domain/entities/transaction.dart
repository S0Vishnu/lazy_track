import 'package:equatable/equatable.dart';

/// Transaction type
enum TransactionType {
  income,
  expense,
}

/// Transaction entity
class Transaction extends Equatable {
  final String id;
  final String userId;
  final TransactionType type;
  final double amount;
  final String currency;
  final String categoryId;
  final String categoryName;
  final DateTime date;
  final DateTime? time;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Transaction({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    this.currency = 'USD',
    required this.categoryId,
    required this.categoryName,
    required this.date,
    this.time,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        type,
        amount,
        currency,
        categoryId,
        categoryName,
        date,
        time,
        note,
        createdAt,
        updatedAt,
      ];
}


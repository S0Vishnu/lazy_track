import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/transaction.dart' as domain;

/// Transaction data model with Firestore serialization
class TransactionModel extends domain.Transaction {
  const TransactionModel({
    required super.id,
    required super.userId,
    required super.type,
    required super.amount,
    super.currency = 'USD',
    required super.categoryId,
    required super.categoryName,
    required super.date,
    super.time,
    super.note,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create TransactionModel from Firestore document
  factory TransactionModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return TransactionModel(
      id: doc.id,
      userId: data['userId'] as String,
      type: domain.TransactionType.values.firstWhere(
        (e) => e.name == data['type'],
        orElse: () => domain.TransactionType.expense,
      ),
      amount: (data['amount'] as num).toDouble(),
      currency: data['currency'] as String? ?? 'USD',
      categoryId: data['categoryId'] as String,
      categoryName: data['categoryName'] as String,
      date: (data['date'] as Timestamp).toDate(),
      time: data['time'] != null
          ? (data['time'] as Timestamp).toDate()
          : null,
      note: data['note'] as String?,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  /// Convert TransactionModel to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'type': type.name,
      'amount': amount,
      'currency': currency,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'date': Timestamp.fromDate(date),
      if (time != null) 'time': Timestamp.fromDate(time!),
      if (note != null) 'note': note,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  /// Create TransactionModel from Transaction entity
  factory TransactionModel.fromEntity(domain.Transaction transaction) {
    return TransactionModel(
      id: transaction.id,
      userId: transaction.userId,
      type: transaction.type,
      amount: transaction.amount,
      currency: transaction.currency,
      categoryId: transaction.categoryId,
      categoryName: transaction.categoryName,
      date: transaction.date,
      time: transaction.time,
      note: transaction.note,
      createdAt: transaction.createdAt,
      updatedAt: transaction.updatedAt,
    );
  }
}


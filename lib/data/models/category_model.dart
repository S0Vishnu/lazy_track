import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/transaction.dart' as domain;

/// Category data model with Firestore serialization
class CategoryModel extends Category {
  const CategoryModel({
    required super.id,
    required super.userId,
    required super.name,
    required super.type,
    super.icon,
    super.color,
    super.isDefault = false,
    super.isActive = true,
    required super.createdAt,
    required super.updatedAt,
  });

  /// Create CategoryModel from Firestore document
  factory CategoryModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CategoryModel(
      id: doc.id,
      userId: data['userId'] as String,
      name: data['name'] as String,
      type: domain.TransactionType.values.firstWhere(
        (e) => e.name == data['type'],
        orElse: () => domain.TransactionType.expense,
      ),
      icon: data['icon'] as String?,
      color: data['color'] as String?,
      isDefault: data['isDefault'] as bool? ?? false,
      isActive: data['isActive'] as bool? ?? true,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
    );
  }

  /// Convert CategoryModel to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'userId': userId,
      'name': name,
      'type': type.name,
      if (icon != null) 'icon': icon,
      if (color != null) 'color': color,
      'isDefault': isDefault,
      'isActive': isActive,
      'createdAt': Timestamp.fromDate(createdAt),
      'updatedAt': Timestamp.fromDate(updatedAt),
    };
  }

  /// Create CategoryModel from Category entity
  factory CategoryModel.fromEntity(Category category) {
    return CategoryModel(
      id: category.id,
      userId: category.userId,
      name: category.name,
      type: category.type,
      icon: category.icon,
      color: category.color,
      isDefault: category.isDefault,
      isActive: category.isActive,
      createdAt: category.createdAt,
      updatedAt: category.updatedAt,
    );
  }
}


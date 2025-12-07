import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../core/error/exceptions.dart';
import '../../../domain/entities/category.dart';
import '../../../domain/entities/transaction.dart' as domain;
import '../../models/category_model.dart';

/// Firestore datasource for categories
class FirestoreCategoryDatasource {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Get all categories for a user
  Future<List<Category>> getCategories(
    String userId, {
    domain.TransactionType? type,
  }) async {
    try {
      Query query = _firestore
          .collection('users')
          .doc(userId)
          .collection('categories')
          .where('isActive', isEqualTo: true)
          .orderBy('name');

      if (type != null) {
        query = query.where('type', isEqualTo: type.name);
      }

      final snapshot = await query.get();
      return snapshot.docs
          .map((doc) => CategoryModel.fromFirestore(doc))
          .toList();
    } catch (e) {
      throw DataException('Failed to fetch categories: ${e.toString()}');
    }
  }

  /// Get category by ID
  Future<Category> getCategoryById(String userId, String categoryId) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('categories')
          .doc(categoryId)
          .get();

      if (!doc.exists) {
        throw const NotFoundException('Category');
      }

      return CategoryModel.fromFirestore(doc);
    } catch (e) {
      if (e is NotFoundException) rethrow;
      throw DataException('Failed to fetch category: ${e.toString()}');
    }
  }

  /// Create a new category
  Future<Category> createCategory(Category category) async {
    try {
      final categoryModel = CategoryModel.fromEntity(category);
      final docRef = _firestore
          .collection('users')
          .doc(category.userId)
          .collection('categories')
          .doc(category.id);

      await docRef.set(categoryModel.toFirestore());
      return categoryModel;
    } catch (e) {
      throw DataException('Failed to create category: ${e.toString()}');
    }
  }

  /// Update an existing category
  Future<Category> updateCategory(Category category) async {
    try {
      final categoryModel = CategoryModel.fromEntity(category);
      final docRef = _firestore
          .collection('users')
          .doc(category.userId)
          .collection('categories')
          .doc(category.id);

      await docRef.update(categoryModel.toFirestore());
      return categoryModel;
    } catch (e) {
      throw DataException('Failed to update category: ${e.toString()}');
    }
  }

  /// Delete a category
  Future<void> deleteCategory(String userId, String categoryId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('categories')
          .doc(categoryId)
          .delete();
    } catch (e) {
      throw DataException('Failed to delete category: ${e.toString()}');
    }
  }

  /// Get default categories
  Future<List<Category>> getDefaultCategories() async {
    // Return predefined default categories
    final now = DateTime.now();
    return [
      // Income categories
      CategoryModel(
        id: 'default_salary',
        userId: 'system',
        name: 'Salary',
        type: domain.TransactionType.income,
        icon: '💰',
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      ),
      CategoryModel(
        id: 'default_freelance',
        userId: 'system',
        name: 'Freelance',
        type: domain.TransactionType.income,
        icon: '💼',
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      ),
      // Expense categories
      CategoryModel(
        id: 'default_food',
        userId: 'system',
        name: 'Food',
        type: domain.TransactionType.expense,
        icon: '🍔',
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      ),
      CategoryModel(
        id: 'default_transport',
        userId: 'system',
        name: 'Transport',
        type: domain.TransactionType.expense,
        icon: '🚗',
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      ),
      CategoryModel(
        id: 'default_shopping',
        userId: 'system',
        name: 'Shopping',
        type: domain.TransactionType.expense,
        icon: '🛍️',
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      ),
      CategoryModel(
        id: 'default_bills',
        userId: 'system',
        name: 'Bills',
        type: domain.TransactionType.expense,
        icon: '📄',
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      ),
      CategoryModel(
        id: 'default_entertainment',
        userId: 'system',
        name: 'Entertainment',
        type: domain.TransactionType.expense,
        icon: '🎬',
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      ),
    ];
  }

  /// Check if category has transactions
  Future<bool> hasTransactions(String userId, String categoryId) async {
    try {
      final snapshot = await _firestore
          .collection('users')
          .doc(userId)
          .collection('transactions')
          .where('categoryId', isEqualTo: categoryId)
          .limit(1)
          .get();

      return snapshot.docs.isNotEmpty;
    } catch (e) {
      throw DataException('Failed to check category transactions: ${e.toString()}');
    }
  }
}


import '../../core/error/failures.dart';
import '../entities/category.dart';
import '../entities/transaction.dart';

/// Category repository interface
abstract class CategoryRepositoryInterface {
  /// Get all categories for a user
  Future<({Failure? failure, List<Category>? categories})> getCategories(
    String userId, {
    TransactionType? type,
  });

  /// Get category by ID
  Future<({Failure? failure, Category? category})> getCategoryById(
    String userId,
    String categoryId,
  );

  /// Create a new category
  Future<({Failure? failure, Category? category})> createCategory(Category category);

  /// Update an existing category
  Future<({Failure? failure, Category? category})> updateCategory(Category category);

  /// Delete a category
  Future<Failure?> deleteCategory(
    String userId,
    String categoryId,
  );

  /// Get default categories
  Future<({Failure? failure, List<Category>? categories})> getDefaultCategories();

  /// Check if category has transactions
  Future<({Failure? failure, bool? hasTransactions})> hasTransactions(
    String userId,
    String categoryId,
  );
}


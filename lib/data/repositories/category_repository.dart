import '../../core/error/failures.dart';
import '../../core/error/exceptions.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/category_repository_interface.dart';
import '../datasources/remote/firestore_category_datasource.dart';

/// Category repository implementation
class CategoryRepository implements CategoryRepositoryInterface {
  final FirestoreCategoryDatasource _remoteDatasource;

  CategoryRepository({
    required FirestoreCategoryDatasource remoteDatasource,
  }) : _remoteDatasource = remoteDatasource;

  @override
  Future<({Failure? failure, List<Category>? categories})> getCategories(
    String userId, {
    TransactionType? type,
  }) async {
    try {
      final categories = await _remoteDatasource.getCategories(userId, type: type);
      return (failure: null, categories: categories);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), categories: null);
    }
  }

  @override
  Future<({Failure? failure, Category? category})> getCategoryById(
    String userId,
    String categoryId,
  ) async {
    try {
      final category = await _remoteDatasource.getCategoryById(userId, categoryId);
      return (failure: null, category: category);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), category: null);
    }
  }

  @override
  Future<({Failure? failure, Category? category})> createCategory(Category category) async {
    try {
      final created = await _remoteDatasource.createCategory(category);
      return (failure: null, category: created);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), category: null);
    }
  }

  @override
  Future<({Failure? failure, Category? category})> updateCategory(Category category) async {
    try {
      final updated = await _remoteDatasource.updateCategory(category);
      return (failure: null, category: updated);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), category: null);
    }
  }

  @override
  Future<Failure?> deleteCategory(String userId, String categoryId) async {
    try {
      await _remoteDatasource.deleteCategory(userId, categoryId);
      return null;
    } catch (e) {
      return _mapExceptionToFailure(e);
    }
  }

  @override
  Future<({Failure? failure, List<Category>? categories})> getDefaultCategories() async {
    try {
      final categories = await _remoteDatasource.getDefaultCategories();
      return (failure: null, categories: categories);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), categories: null);
    }
  }

  @override
  Future<({Failure? failure, bool? hasTransactions})> hasTransactions(
    String userId,
    String categoryId,
  ) async {
    try {
      final has = await _remoteDatasource.hasTransactions(userId, categoryId);
      return (failure: null, hasTransactions: has);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), hasTransactions: null);
    }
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


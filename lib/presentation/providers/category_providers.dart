import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/remote/firestore_category_datasource.dart';
import '../../data/repositories/category_repository.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/transaction.dart';

/// Category repository provider
final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepository(
    remoteDatasource: FirestoreCategoryDatasource(),
  );
});

/// Categories provider
final categoriesProvider = FutureProvider.family<List<Category>, CategoryFilter>((ref, filter) async {
  final repository = ref.watch(categoryRepositoryProvider);
  final result = await repository.getCategories(filter.userId, type: filter.type);
  if (result.failure != null) {
    throw Exception(result.failure!.message);
  }
  return result.categories ?? [];
});

/// Category filter class
class CategoryFilter {
  final String userId;
  final TransactionType? type;

  CategoryFilter({
    required this.userId,
    this.type,
  });
}


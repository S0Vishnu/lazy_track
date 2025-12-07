import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local/secure_storage_datasource.dart';
import '../../data/datasources/remote/firebase_auth_datasource.dart';
import '../../data/repositories/auth_repository.dart';
import '../../domain/entities/user.dart';

/// Auth repository provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    remoteDatasource: FirebaseAuthDatasource(),
    secureStorage: SecureStorageDatasource(),
  );
});

/// Current user stream provider
final currentUserStreamProvider = StreamProvider<User?>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return repository.authStateChanges();
});

/// Current user provider
final currentUserProvider = FutureProvider<User?>((ref) async {
  final repository = ref.watch(authRepositoryProvider);
  final result = await repository.getCurrentUser();
  return result.user;
});


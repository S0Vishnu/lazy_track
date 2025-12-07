import '../../core/error/failures.dart';
import '../../core/error/exceptions.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository_interface.dart';
import '../datasources/remote/firebase_auth_datasource.dart';
import '../datasources/local/secure_storage_datasource.dart';

/// Authentication repository implementation
class AuthRepository implements AuthRepositoryInterface {
  final FirebaseAuthDatasource _remoteDatasource;
  final SecureStorageDatasource _secureStorage;

  AuthRepository({
    required FirebaseAuthDatasource remoteDatasource,
    required SecureStorageDatasource secureStorage,
  })  : _remoteDatasource = remoteDatasource,
        _secureStorage = secureStorage;

  @override
  Future<({Failure? failure, User? user})> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDatasource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return (failure: null, user: user);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), user: null);
    }
  }

  @override
  Future<({Failure? failure, User? user})> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final user = await _remoteDatasource.signUpWithEmailAndPassword(
        email: email,
        password: password,
        displayName: displayName,
      );
      return (failure: null, user: user);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), user: null);
    }
  }

  @override
  Future<({Failure? failure, User? user})> signInWithGoogle() async {
    try {
      final user = await _remoteDatasource.signInWithGoogle();
      return (failure: null, user: user);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), user: null);
    }
  }

  @override
  Future<({Failure? failure, User? user})> signInWithApple() async {
    try {
      final user = await _remoteDatasource.signInWithApple();
      return (failure: null, user: user);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), user: null);
    }
  }

  @override
  Future<Failure?> signOut() async {
    try {
      await _remoteDatasource.signOut();
      await _secureStorage.clearAll();
      return null;
    } catch (e) {
      return _mapExceptionToFailure(e);
    }
  }

  @override
  Future<({Failure? failure, User? user})> getCurrentUser() async {
    try {
      final user = _remoteDatasource.getCurrentUser();
      return (failure: null, user: user);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), user: null);
    }
  }

  @override
  Stream<User?> authStateChanges() {
    return _remoteDatasource.authStateChanges();
  }

  @override
  Future<({Failure? failure, User? user})> updateProfile({
    String? displayName,
    String? photoUrl,
  }) async {
    try {
      final user = await _remoteDatasource.updateProfile(
        displayName: displayName,
        photoUrl: photoUrl,
      );
      return (failure: null, user: user);
    } catch (e) {
      return (failure: _mapExceptionToFailure(e), user: null);
    }
  }

  Failure _mapExceptionToFailure(dynamic exception) {
    if (exception is NetworkException) {
      return NetworkFailure(exception.message);
    }
    if (exception is AuthException) {
      return AuthFailure(exception.message);
    }
    if (exception is DataException) {
      return DataFailure(exception.message);
    }
    return DataFailure(exception.toString());
  }
}


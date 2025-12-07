import '../../core/error/failures.dart';
import '../entities/user.dart';

/// Authentication repository interface
abstract class AuthRepositoryInterface {
  /// Sign in with email and password
  Future<({Failure? failure, User? user})> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Sign up with email and password
  Future<({Failure? failure, User? user})> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? displayName,
  });

  /// Sign in with Google
  Future<({Failure? failure, User? user})> signInWithGoogle();

  /// Sign in with Apple
  Future<({Failure? failure, User? user})> signInWithApple();

  /// Sign out
  Future<Failure?> signOut();

  /// Get current user
  Future<({Failure? failure, User? user})> getCurrentUser();

  /// Stream of auth state changes
  Stream<User?> authStateChanges();

  /// Update user profile
  Future<({Failure? failure, User? user})> updateProfile({
    String? displayName,
    String? photoUrl,
  });
}


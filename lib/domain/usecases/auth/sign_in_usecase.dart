import '../../repositories/auth_repository_interface.dart';

/// Use case for signing in with email and password
class SignInUseCase {
  final AuthRepositoryInterface repository;

  SignInUseCase(this.repository);

  Future<({String? error, dynamic user})> call({
    required String email,
    required String password,
  }) async {
    final result = await repository.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (result.failure != null) {
      return (error: result.failure!.message, user: null);
    }

    return (error: null, user: result.user);
  }
}


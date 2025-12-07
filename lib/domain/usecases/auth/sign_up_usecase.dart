import '../../repositories/auth_repository_interface.dart';

/// Use case for signing up with email and password
class SignUpUseCase {
  final AuthRepositoryInterface repository;

  SignUpUseCase(this.repository);

  Future<({String? error, dynamic user})> call({
    required String email,
    required String password,
    String? displayName,
  }) async {
    final result = await repository.signUpWithEmailAndPassword(
      email: email,
      password: password,
      displayName: displayName,
    );

    if (result.failure != null) {
      return (error: result.failure!.message, user: null);
    }

    return (error: null, user: result.user);
  }
}


/// Base exception class
abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message);
}

class ServerException extends AppException {
  const ServerException(super.message);
}

/// Authentication exceptions
class AuthException extends AppException {
  const AuthException(super.message);
}

class InvalidCredentialsException extends AuthException {
  const InvalidCredentialsException() : super('Invalid email or password');
}

class UserNotFoundException extends AuthException {
  const UserNotFoundException() : super('User not found');
}

class EmailAlreadyInUseException extends AuthException {
  const EmailAlreadyInUseException() : super('Email already in use');
}

class WeakPasswordException extends AuthException {
  const WeakPasswordException() : super('Password is too weak');
}

/// Data exceptions
class DataException extends AppException {
  const DataException(super.message);
}

class NotFoundException extends DataException {
  const NotFoundException([String? resource])
      : super(resource != null ? '$resource not found' : 'Resource not found');
}

class ValidationException extends DataException {
  const ValidationException(super.message);
}

/// Permission exceptions
class PermissionException extends AppException {
  const PermissionException(super.message);
}

/// Cache exceptions
class CacheException extends AppException {
  const CacheException(super.message);
}


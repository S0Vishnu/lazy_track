import 'package:equatable/equatable.dart';

/// Base failure class
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

/// Network failures
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

/// Data failures
class DataFailure extends Failure {
  const DataFailure(super.message);
}

class NotFoundFailure extends DataFailure {
  const NotFoundFailure([String? resource])
      : super(resource != null ? '$resource not found' : 'Resource not found');
}

class ValidationFailure extends DataFailure {
  const ValidationFailure(super.message);
}

/// Permission failures
class PermissionFailure extends Failure {
  const PermissionFailure(super.message);
}

/// Cache failures
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}


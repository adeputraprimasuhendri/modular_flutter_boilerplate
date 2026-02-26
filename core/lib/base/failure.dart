abstract class AppFailure implements Exception {
  final String message;
  const AppFailure(this.message);

  @override
  String toString() => message;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure([super.message = 'Network error']);
}

class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure([super.message = 'Unauthorized']);
}

class ValidationFailure extends AppFailure {
  const ValidationFailure([super.message = 'Invalid input']);
}

class UnknownFailure extends AppFailure {
  const UnknownFailure([super.message = 'Unknown error']);
}

class ServerFailure extends AppFailure {
  final int? code;
  const ServerFailure([super.message = 'Server error', this.code]);
}

class CacheFailure extends AppFailure {
  const CacheFailure([super.message = 'Cache error']);
}

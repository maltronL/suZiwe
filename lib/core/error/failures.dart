abstract class Failure implements Exception {
  final String message;
  final dynamic error;

  Failure(this.message, [this.error]);
}

class NetworkFailure extends Failure {
  NetworkFailure([super.message = 'Network error occurred', super.error]);
}

class CacheFailure extends Failure {
  CacheFailure([super.message = 'Cache error occurred', super.error]);
}
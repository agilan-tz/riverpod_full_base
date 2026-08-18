abstract class ExceptionCustom implements Exception {
  final String message;
  ExceptionCustom(this.message);
}

class ServerException implements ExceptionCustom {
  @override
  final String message;
  ServerException([this.message = 'Server Exception occurred']);
}

class CacheException implements ExceptionCustom {
  @override
  final String message;
  CacheException([this.message = 'Cache Exception occurred']);
}

class NetworkException implements ExceptionCustom {
  @override
  final String message;
  NetworkException([this.message = 'Network Connection Error']);
}

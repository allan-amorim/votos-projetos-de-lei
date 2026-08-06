sealed class ApiException implements Exception {
  const ApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

class NetworkException extends ApiException {
  const NetworkException()
    : super('Não foi possível conectar à API da Câmara. Verifique sua conexão.');
}

class NotFoundException extends ApiException {
  const NotFoundException() : super('Recurso não encontrado (HTTP 404).');
}

class RateLimitException extends ApiException {
  const RateLimitException()
    : super('Muitas requisições — aguarde um instante e tente novamente.');
}

class UnexpectedApiException extends ApiException {
  UnexpectedApiException(int statusCode)
    : super('A API retornou um erro inesperado (HTTP $statusCode).');
}

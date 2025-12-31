/// ============================================
/// Exceptions - Excepciones de la aplicación
/// ============================================
/// Define excepciones personalizadas para la capa de datos.
/// 
/// Las excepciones se lanzan en DataSources y se convierten
/// a Failures en los Repositories.

/// Excepción base de la aplicación
class AppException implements Exception {
  final String message;
  final int? statusCode;
  
  const AppException({
    required this.message,
    this.statusCode,
  });
  
  @override
  String toString() => 'AppException: $message (code: $statusCode)';
}

/// Excepción de servidor
class ServerException extends AppException {
  const ServerException({
    String message = 'Error del servidor',
    int? statusCode,
  }) : super(message: message, statusCode: statusCode);
}

/// Excepción de red/conexión
class NetworkException extends AppException {
  const NetworkException({
    String message = 'Error de conexión',
  }) : super(message: message);
}

/// Excepción de autenticación
class AuthException extends AppException {
  const AuthException({
    String message = 'Error de autenticación',
    int? statusCode,
  }) : super(message: message, statusCode: statusCode);
}

/// Excepción de caché
class CacheException extends AppException {
  const CacheException({
    String message = 'Error de caché',
  }) : super(message: message);
}

/// Excepción de validación
class ValidationException extends AppException {
  final Map<String, dynamic>? errors;
  
  const ValidationException({
    String message = 'Datos inválidos',
    this.errors,
    int? statusCode,
  }) : super(message: message, statusCode: statusCode);
}

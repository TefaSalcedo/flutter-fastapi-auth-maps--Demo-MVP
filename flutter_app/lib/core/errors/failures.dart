/// ============================================
/// Failures - Errores de dominio
/// ============================================
/// Define los tipos de errores que pueden ocurrir en la app.
/// 
/// Usamos Failure en lugar de excepciones para:
/// - Manejo funcional de errores con Either
/// - Mensajes de error consistentes
/// - Fácil testing

import 'package:equatable/equatable.dart';

/// Clase base para todos los failures
abstract class Failure extends Equatable {
  /// Mensaje descriptivo del error
  final String message;
  
  const Failure(this.message);
  
  @override
  List<Object> get props => [message];
}

/// Error de servidor (5xx)
class ServerFailure extends Failure {
  const ServerFailure([String message = 'Error del servidor']) : super(message);
}

/// Error de conexión (sin internet, timeout)
class NetworkFailure extends Failure {
  const NetworkFailure([String message = 'Error de conexión']) : super(message);
}

/// Error de autenticación (401, 403)
class AuthFailure extends Failure {
  const AuthFailure([String message = 'Error de autenticación']) : super(message);
}

/// Error de validación (400, 422)
class ValidationFailure extends Failure {
  const ValidationFailure([String message = 'Datos inválidos']) : super(message);
}

/// Error cuando un recurso no existe (404)
class NotFoundFailure extends Failure {
  const NotFoundFailure([String message = 'Recurso no encontrado']) : super(message);
}

/// Error de caché local
class CacheFailure extends Failure {
  const CacheFailure([String message = 'Error de caché']) : super(message);
}

/// Error de permisos del dispositivo
class PermissionFailure extends Failure {
  const PermissionFailure([String message = 'Permiso denegado']) : super(message);
}

/// Error de ubicación
class LocationFailure extends Failure {
  const LocationFailure([String message = 'Error de ubicación']) : super(message);
}

/// Error genérico/desconocido
class UnknownFailure extends Failure {
  const UnknownFailure([String message = 'Error desconocido']) : super(message);
}

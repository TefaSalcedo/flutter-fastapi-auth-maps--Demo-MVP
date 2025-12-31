/// ============================================
/// Auth States - Estados de autenticación
/// ============================================
/// Define los posibles estados del AuthBloc.
/// 
/// Los estados representan el estado actual de la autenticación
/// y se usan para actualizar la UI.

part of 'auth_bloc.dart';

/// Clase base para todos los estados de auth
abstract class AuthState extends Equatable {
  const AuthState();
  
  @override
  List<Object?> get props => [];
}

/// Estado inicial - aún no se ha verificado la sesión
class AuthInitial extends AuthState {}

/// Estado de carga - operación en progreso
class AuthLoading extends AuthState {}

/// Estado autenticado - usuario con sesión activa
class AuthAuthenticated extends AuthState {
  final UserEntity user;
  
  const AuthAuthenticated(this.user);
  
  @override
  List<Object?> get props => [user];
}

/// Estado no autenticado - sin sesión
class AuthUnauthenticated extends AuthState {}

/// Estado de error - operación fallida
class AuthError extends AuthState {
  final String message;
  
  const AuthError(this.message);
  
  @override
  List<Object?> get props => [message];
}

/// Estado de registro exitoso
/// Diferente de AuthAuthenticated porque después del registro
/// el usuario debe hacer login
class AuthRegistered extends AuthState {
  final UserEntity user;
  
  const AuthRegistered(this.user);
  
  @override
  List<Object?> get props => [user];
}

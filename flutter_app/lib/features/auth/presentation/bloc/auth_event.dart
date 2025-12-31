/// ============================================
/// Auth Events - Eventos de autenticación
/// ============================================
/// Define los eventos que el AuthBloc puede recibir.
/// 
/// Los eventos representan acciones del usuario o del sistema
/// que pueden cambiar el estado de autenticación.

part of 'auth_bloc.dart';

/// Clase base para todos los eventos de auth
abstract class AuthEvent extends Equatable {
  const AuthEvent();
  
  @override
  List<Object?> get props => [];
}

/// Evento: Verificar si hay sesión activa
/// Se dispara al iniciar la app
class AuthCheckRequested extends AuthEvent {}

/// Evento: Iniciar sesión
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  
  const AuthLoginRequested({
    required this.email,
    required this.password,
  });
  
  @override
  List<Object?> get props => [email, password];
}

/// Evento: Registrar nuevo usuario
class AuthRegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String fullName;
  
  const AuthRegisterRequested({
    required this.email,
    required this.password,
    required this.fullName,
  });
  
  @override
  List<Object?> get props => [email, password, fullName];
}

/// Evento: Cerrar sesión
class AuthLogoutRequested extends AuthEvent {}

/// ============================================
/// Auth Repository - Contrato del repositorio
/// ============================================
/// Define la interfaz que debe implementar el repositorio.
/// 
/// Esta es una clase abstracta (contrato) que:
/// - Define qué operaciones están disponibles
/// - No especifica cómo se implementan
/// - Permite cambiar la implementación sin afectar el dominio

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_tokens.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  /// Registra un nuevo usuario
  /// 
  /// Retorna [UserEntity] si es exitoso, [Failure] si hay error
  Future<Either<Failure, UserEntity>> register({
    required String email,
    required String password,
    required String fullName,
  });
  
  /// Inicia sesión con email y contraseña
  /// 
  /// Retorna [AuthTokens] si es exitoso, [Failure] si hay error
  Future<Either<Failure, AuthTokens>> login({
    required String email,
    required String password,
  });
  
  /// Cierra la sesión actual
  /// 
  /// Elimina los tokens almacenados localmente
  Future<Either<Failure, void>> logout();
  
  /// Obtiene el usuario actual desde el token almacenado
  /// 
  /// Retorna [UserEntity] si hay sesión activa, [Failure] si no
  Future<Either<Failure, UserEntity>> getCurrentUser();
  
  /// Verifica si hay una sesión activa
  Future<bool> isLoggedIn();
  
  /// Refresca los tokens de acceso
  Future<Either<Failure, AuthTokens>> refreshTokens();
}

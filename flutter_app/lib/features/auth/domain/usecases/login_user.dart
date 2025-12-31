/// ============================================
/// Login User - Caso de uso de login
/// ============================================
/// Encapsula la lógica de iniciar sesión.
/// 
/// Los casos de uso:
/// - Contienen una única operación de negocio
/// - Son independientes del framework
/// - Facilitan el testing

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/auth_tokens.dart';
import '../repositories/auth_repository.dart';

/// Parámetros para el caso de uso
class LoginParams {
  final String email;
  final String password;
  
  const LoginParams({
    required this.email,
    required this.password,
  });
}

/// Caso de uso: Iniciar sesión
class LoginUser {
  final AuthRepository _repository;
  
  LoginUser(this._repository);
  
  /// Ejecuta el caso de uso
  /// 
  /// [params] contiene email y password
  /// Retorna [AuthTokens] si es exitoso, [Failure] si hay error
  Future<Either<Failure, AuthTokens>> call(LoginParams params) async {
    return await _repository.login(
      email: params.email,
      password: params.password,
    );
  }
}

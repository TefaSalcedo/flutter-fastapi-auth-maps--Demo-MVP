/// ============================================
/// Register User - Caso de uso de registro
/// ============================================
/// Encapsula la lógica de registrar un nuevo usuario.

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Parámetros para el caso de uso
class RegisterParams {
  final String email;
  final String password;
  final String fullName;
  
  const RegisterParams({
    required this.email,
    required this.password,
    required this.fullName,
  });
}

/// Caso de uso: Registrar usuario
class RegisterUser {
  final AuthRepository _repository;
  
  RegisterUser(this._repository);
  
  /// Ejecuta el caso de uso
  /// 
  /// [params] contiene email, password y fullName
  /// Retorna [UserEntity] si es exitoso, [Failure] si hay error
  Future<Either<Failure, UserEntity>> call(RegisterParams params) async {
    return await _repository.register(
      email: params.email,
      password: params.password,
      fullName: params.fullName,
    );
  }
}

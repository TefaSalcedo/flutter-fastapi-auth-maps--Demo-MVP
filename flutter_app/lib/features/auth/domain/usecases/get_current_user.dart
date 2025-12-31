/// ============================================
/// Get Current User - Caso de uso
/// ============================================
/// Obtiene el usuario actualmente autenticado.

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso: Obtener usuario actual
class GetCurrentUser {
  final AuthRepository _repository;
  
  GetCurrentUser(this._repository);
  
  /// Ejecuta el caso de uso
  /// 
  /// Retorna [UserEntity] si hay sesión activa, [Failure] si no
  Future<Either<Failure, UserEntity>> call() async {
    return await _repository.getCurrentUser();
  }
}

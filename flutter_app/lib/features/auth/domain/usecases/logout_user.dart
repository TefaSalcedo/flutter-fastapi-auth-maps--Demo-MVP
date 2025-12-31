/// ============================================
/// Logout User - Caso de uso de logout
/// ============================================
/// Encapsula la lógica de cerrar sesión.

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../repositories/auth_repository.dart';

/// Caso de uso: Cerrar sesión
class LogoutUser {
  final AuthRepository _repository;
  
  LogoutUser(this._repository);
  
  /// Ejecuta el caso de uso
  /// 
  /// Elimina los tokens almacenados y cierra la sesión
  Future<Either<Failure, void>> call() async {
    return await _repository.logout();
  }
}

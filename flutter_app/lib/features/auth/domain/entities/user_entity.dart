/// ============================================
/// User Entity - Entidad de Usuario
/// ============================================
/// Representa un usuario en la capa de dominio.
/// 
/// Las entidades son objetos de negocio puros:
/// - No dependen de frameworks externos
/// - No tienen lógica de serialización
/// - Representan conceptos del dominio

import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  /// ID único del usuario
  final String id;
  
  /// Correo electrónico
  final String email;
  
  /// Nombre completo
  final String fullName;
  
  /// Si el usuario está activo
  final bool isActive;
  
  /// Fecha de creación
  final DateTime createdAt;
  
  const UserEntity({
    required this.id,
    required this.email,
    required this.fullName,
    required this.isActive,
    required this.createdAt,
  });
  
  @override
  List<Object?> get props => [id, email, fullName, isActive, createdAt];
  
  @override
  String toString() => 'UserEntity(id: $id, email: $email, fullName: $fullName)';
}

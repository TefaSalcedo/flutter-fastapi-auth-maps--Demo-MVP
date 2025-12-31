/// ============================================
/// User Model - Modelo de datos de usuario
/// ============================================
/// Extiende UserEntity agregando serialización JSON.
/// 
/// Los modelos:
/// - Heredan de las entidades del dominio
/// - Agregan lógica de serialización (fromJson, toJson)
/// - Se usan en la capa de datos

import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.id,
    required super.email,
    required super.fullName,
    required super.isActive,
    required super.createdAt,
  });
  
  /// Crea un UserModel desde JSON (respuesta de la API)
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      fullName: json['full_name'] as String,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
  
  /// Convierte a JSON (para almacenar localmente)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
    };
  }
  
  /// Crea un UserModel desde una entidad
  factory UserModel.fromEntity(UserEntity entity) {
    return UserModel(
      id: entity.id,
      email: entity.email,
      fullName: entity.fullName,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
    );
  }
}

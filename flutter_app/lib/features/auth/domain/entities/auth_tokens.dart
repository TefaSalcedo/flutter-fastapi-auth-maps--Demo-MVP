/// ============================================
/// Auth Tokens - Tokens de autenticación
/// ============================================
/// Representa los tokens JWT recibidos del backend.

import 'package:equatable/equatable.dart';

class AuthTokens extends Equatable {
  /// Token de acceso (corta duración)
  final String accessToken;
  
  /// Token de refresco (larga duración)
  final String refreshToken;
  
  /// Tipo de token (siempre "bearer")
  final String tokenType;
  
  const AuthTokens({
    required this.accessToken,
    required this.refreshToken,
    this.tokenType = 'bearer',
  });
  
  @override
  List<Object?> get props => [accessToken, refreshToken, tokenType];
}

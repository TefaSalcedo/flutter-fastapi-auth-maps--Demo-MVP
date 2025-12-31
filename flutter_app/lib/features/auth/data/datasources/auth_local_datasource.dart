/// ============================================
/// Auth Local DataSource - Fuente de datos local
/// ============================================
/// Maneja el almacenamiento local de tokens y datos de usuario.
/// 
/// Usa FlutterSecureStorage para tokens (encriptado)
/// y SharedPreferences para datos no sensibles.

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/errors/exceptions.dart';

/// Contrato del datasource local
abstract class AuthLocalDataSource {
  /// Guarda los tokens de autenticación
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });
  
  /// Obtiene el access token
  Future<String?> getAccessToken();
  
  /// Obtiene el refresh token
  Future<String?> getRefreshToken();
  
  /// Elimina todos los tokens (logout)
  Future<void> clearTokens();
  
  /// Verifica si hay tokens guardados
  Future<bool> hasTokens();
}

/// Implementación del datasource local
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final FlutterSecureStorage _secureStorage;
  
  AuthLocalDataSourceImpl({required FlutterSecureStorage secureStorage})
      : _secureStorage = secureStorage;
  
  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    try {
      await Future.wait([
        _secureStorage.write(
          key: StorageKeys.accessToken,
          value: accessToken,
        ),
        _secureStorage.write(
          key: StorageKeys.refreshToken,
          value: refreshToken,
        ),
      ]);
    } catch (e) {
      throw CacheException(message: 'Error al guardar tokens: $e');
    }
  }
  
  @override
  Future<String?> getAccessToken() async {
    try {
      return await _secureStorage.read(key: StorageKeys.accessToken);
    } catch (e) {
      throw CacheException(message: 'Error al leer access token: $e');
    }
  }
  
  @override
  Future<String?> getRefreshToken() async {
    try {
      return await _secureStorage.read(key: StorageKeys.refreshToken);
    } catch (e) {
      throw CacheException(message: 'Error al leer refresh token: $e');
    }
  }
  
  @override
  Future<void> clearTokens() async {
    try {
      await Future.wait([
        _secureStorage.delete(key: StorageKeys.accessToken),
        _secureStorage.delete(key: StorageKeys.refreshToken),
      ]);
    } catch (e) {
      throw CacheException(message: 'Error al eliminar tokens: $e');
    }
  }
  
  @override
  Future<bool> hasTokens() async {
    try {
      final accessToken = await getAccessToken();
      return accessToken != null && accessToken.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}

/// ============================================
/// Auth Interceptor - Interceptor de autenticación
/// ============================================
/// Agrega automáticamente el token JWT a las solicitudes.
/// 
/// Responsabilidades:
/// - Agregar header Authorization con el token
/// - Manejar refresh de token cuando expire (futuro)

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../constants/storage_keys.dart';

class AuthInterceptor extends Interceptor {
  final FlutterSecureStorage _secureStorage;
  
  AuthInterceptor({
    required FlutterSecureStorage secureStorage,
  }) : _secureStorage = secureStorage;
  
  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Obtener token almacenado
    final token = await _secureStorage.read(key: StorageKeys.accessToken);
    
    // Si hay token, agregarlo al header
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    
    return handler.next(options);
  }
  
  @override
  void onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    // Si el error es 401 (no autorizado), podríamos intentar refresh
    // Por ahora, solo pasamos el error
    if (err.response?.statusCode == 401) {
      // TODO: Implementar refresh automático de token
      // Por ahora, el usuario deberá hacer login de nuevo
    }
    
    return handler.next(err);
  }
}

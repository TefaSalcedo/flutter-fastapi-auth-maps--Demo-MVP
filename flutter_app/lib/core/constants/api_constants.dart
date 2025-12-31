/// ============================================
/// API Constants - Constantes de la API
/// ============================================
/// Centraliza todas las URLs y configuraciones de la API.
/// 
/// Cambiar BASE_URL según el entorno:
/// - Desarrollo local: http://10.0.2.2:8000 (emulador Android)
/// - Desarrollo físico: http://TU_IP_LOCAL:8000
/// - Producción: https://tu-dominio.com

class ApiConstants {
  // Prevenir instanciación
  ApiConstants._();
  
  /// URL base del backend
  /// 
  /// NOTA: En Android Emulator, localhost es 10.0.2.2
  /// En dispositivo físico, usar la IP de tu computadora
  static const String baseUrl = 'http://10.0.2.2:8000';
  
  /// Prefijo de la API v1
  static const String apiPrefix = '/api/v1';
  
  /// URL completa de la API
  static const String apiUrl = '$baseUrl$apiPrefix';
  
  // ==========================================
  // Endpoints de Autenticación
  // ==========================================
  static const String register = '$apiUrl/auth/register';
  static const String login = '$apiUrl/auth/login';
  static const String refresh = '$apiUrl/auth/refresh';
  
  // ==========================================
  // Endpoints de Usuario
  // ==========================================
  static const String userMe = '$apiUrl/users/me';
  
  // ==========================================
  // Timeouts
  // ==========================================
  static const int connectTimeout = 30000; // 30 segundos
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;
}

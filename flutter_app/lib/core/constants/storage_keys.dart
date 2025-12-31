/// ============================================
/// Storage Keys - Claves de almacenamiento
/// ============================================
/// Define las claves usadas para almacenar datos localmente.
/// Centralizar evita errores de typos y facilita mantenimiento.

class StorageKeys {
  // Prevenir instanciación
  StorageKeys._();
  
  // ==========================================
  // Tokens de autenticación (SecureStorage)
  // ==========================================
  
  /// Token de acceso JWT
  static const String accessToken = 'access_token';
  
  /// Token de refresco JWT
  static const String refreshToken = 'refresh_token';
  
  // ==========================================
  // Datos de usuario (SharedPreferences)
  // ==========================================
  
  /// Datos del usuario en JSON
  static const String userData = 'user_data';
  
  /// Si el usuario ha completado onboarding
  static const String onboardingComplete = 'onboarding_complete';
  
  // ==========================================
  // Configuración de la app
  // ==========================================
  
  /// Tema seleccionado (light/dark/system)
  static const String themeMode = 'theme_mode';
}

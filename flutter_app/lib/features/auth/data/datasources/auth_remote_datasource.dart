/// ============================================
/// Auth Remote DataSource - Fuente de datos remota
/// ============================================
/// Maneja las llamadas a la API de autenticación.
/// 
/// Responsabilidades:
/// - Hacer requests HTTP al backend
/// - Parsear respuestas JSON a modelos
/// - Lanzar excepciones en caso de error

import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_client.dart';
import '../models/auth_tokens_model.dart';
import '../models/user_model.dart';

/// Contrato del datasource remoto
abstract class AuthRemoteDataSource {
  /// Registra un nuevo usuario
  Future<UserModel> register({
    required String email,
    required String password,
    required String fullName,
  });
  
  /// Inicia sesión
  Future<AuthTokensModel> login({
    required String email,
    required String password,
  });
  
  /// Obtiene el usuario actual
  Future<UserModel> getCurrentUser();
  
  /// Refresca los tokens
  Future<AuthTokensModel> refreshTokens(String refreshToken);
}

/// Implementación del datasource remoto
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient _apiClient;
  
  AuthRemoteDataSourceImpl({required ApiClient apiClient})
      : _apiClient = apiClient;
  
  @override
  Future<UserModel> register({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.register,
      data: {
        'email': email,
        'password': password,
        'full_name': fullName,
      },
    );
    
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }
  
  @override
  Future<AuthTokensModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.login,
      data: {
        'email': email,
        'password': password,
      },
    );
    
    return AuthTokensModel.fromJson(response.data as Map<String, dynamic>);
  }
  
  @override
  Future<UserModel> getCurrentUser() async {
    final response = await _apiClient.get(ApiConstants.userMe);
    
    return UserModel.fromJson(response.data as Map<String, dynamic>);
  }
  
  @override
  Future<AuthTokensModel> refreshTokens(String refreshToken) async {
    final response = await _apiClient.post(
      ApiConstants.refresh,
      data: {
        'refresh_token': refreshToken,
      },
    );
    
    return AuthTokensModel.fromJson(response.data as Map<String, dynamic>);
  }
}

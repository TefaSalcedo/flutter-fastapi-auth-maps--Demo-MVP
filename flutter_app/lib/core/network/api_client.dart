/// ============================================
/// API Client - Cliente HTTP centralizado
/// ============================================
/// Configura Dio con interceptores y manejo de errores.
/// 
/// Responsabilidades:
/// - Configurar timeouts y headers base
/// - Agregar interceptores (auth, logging)
/// - Manejar errores de red de forma consistente

import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import '../errors/exceptions.dart';
import 'auth_interceptor.dart';

class ApiClient {
  final Dio _dio;
  final AuthInterceptor _authInterceptor;
  
  ApiClient({
    required Dio dio,
    required AuthInterceptor authInterceptor,
  })  : _dio = dio,
        _authInterceptor = authInterceptor {
    _configureDio();
  }
  
  /// Configura Dio con opciones base e interceptores
  void _configureDio() {
    _dio.options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(milliseconds: ApiConstants.connectTimeout),
      receiveTimeout: const Duration(milliseconds: ApiConstants.receiveTimeout),
      sendTimeout: const Duration(milliseconds: ApiConstants.sendTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    );
    
    // Agregar interceptores
    _dio.interceptors.addAll([
      _authInterceptor,
      _loggingInterceptor(),
    ]);
  }
  
  /// Interceptor de logging para debug
  Interceptor _loggingInterceptor() {
    return InterceptorsWrapper(
      onRequest: (options, handler) {
        print('🌐 REQUEST: ${options.method} ${options.uri}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print('✅ RESPONSE: ${response.statusCode} ${response.requestOptions.uri}');
        return handler.next(response);
      },
      onError: (error, handler) {
        print('❌ ERROR: ${error.response?.statusCode} ${error.message}');
        return handler.next(error);
      },
    );
  }
  
  // ==========================================
  // Métodos HTTP
  // ==========================================
  
  /// GET request
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  /// POST request
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  /// PUT request
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  /// DELETE request
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }
  
  /// Convierte errores de Dio a excepciones de la app
  AppException _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const NetworkException(message: 'Tiempo de conexión agotado');
        
      case DioExceptionType.connectionError:
        return const NetworkException(message: 'Sin conexión a internet');
        
      case DioExceptionType.badResponse:
        return _handleResponseError(error.response);
        
      case DioExceptionType.cancel:
        return const NetworkException(message: 'Solicitud cancelada');
        
      default:
        return NetworkException(message: error.message ?? 'Error de red');
    }
  }
  
  /// Maneja errores según código HTTP
  AppException _handleResponseError(Response? response) {
    final statusCode = response?.statusCode;
    final data = response?.data;
    
    // Extraer mensaje de error del backend
    String message = 'Error del servidor';
    if (data is Map<String, dynamic>) {
      message = data['detail'] ?? data['message'] ?? message;
    }
    
    switch (statusCode) {
      case 400:
        return ValidationException(message: message, statusCode: statusCode);
      case 401:
        return AuthException(message: message, statusCode: statusCode);
      case 403:
        return AuthException(message: 'Acceso denegado', statusCode: statusCode);
      case 404:
        return ServerException(message: 'Recurso no encontrado', statusCode: statusCode);
      case 409:
        return ValidationException(message: message, statusCode: statusCode);
      case 422:
        return ValidationException(message: message, statusCode: statusCode);
      case 500:
      case 502:
      case 503:
        return ServerException(message: message, statusCode: statusCode);
      default:
        return ServerException(message: message, statusCode: statusCode);
    }
  }
}

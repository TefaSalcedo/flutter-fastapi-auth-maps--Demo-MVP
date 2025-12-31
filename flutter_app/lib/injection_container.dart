/// ============================================
/// Injection Container - Inyección de Dependencias
/// ============================================
/// Configura GetIt como service locator para toda la app.
/// 
/// ¿Por qué usar inyección de dependencias?
/// - Desacopla las clases de sus dependencias
/// - Facilita el testing (se pueden mockear dependencias)
/// - Centraliza la creación de objetos
/// - Permite cambiar implementaciones fácilmente

import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/network/api_client.dart';
import 'core/network/auth_interceptor.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/get_current_user.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/domain/usecases/logout_user.dart';
import 'features/auth/domain/usecases/register_user.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/maps/data/datasources/location_datasource.dart';
import 'features/maps/data/repositories/location_repository_impl.dart';
import 'features/maps/domain/repositories/location_repository.dart';
import 'features/maps/domain/usecases/get_current_location.dart';
import 'features/maps/presentation/bloc/map_bloc.dart';

/// Instancia global del service locator
/// sl = Service Locator
final sl = GetIt.instance;

/// Inicializa todas las dependencias
/// 
/// Se llama una vez al inicio de la app en main()
Future<void> init() async {
  // ==========================================
  // External Dependencies (librerías externas)
  // ==========================================
  
  // SharedPreferences - almacenamiento simple
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  
  // FlutterSecureStorage - almacenamiento seguro para tokens
  const secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  sl.registerLazySingleton(() => secureStorage);
  
  // Dio - cliente HTTP
  sl.registerLazySingleton(() => Dio());
  
  // ==========================================
  // Core
  // ==========================================
  
  // API Client con interceptores
  sl.registerLazySingleton(
    () => ApiClient(
      dio: sl(),
      authInterceptor: sl(),
    ),
  );
  
  // Auth Interceptor - agrega token a requests
  sl.registerLazySingleton(
    () => AuthInterceptor(secureStorage: sl()),
  );
  
  // ==========================================
  // Features - Auth
  // ==========================================
  
  // BLoC
  sl.registerFactory(
    () => AuthBloc(
      loginUser: sl(),
      registerUser: sl(),
      logoutUser: sl(),
      getCurrentUser: sl(),
    ),
  );
  
  // Use Cases
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => RegisterUser(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));
  
  // Repository
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );
  
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(apiClient: sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(secureStorage: sl()),
  );
  
  // ==========================================
  // Features - Maps
  // ==========================================
  
  // BLoC
  sl.registerFactory(
    () => MapBloc(getCurrentLocation: sl()),
  );
  
  // Use Cases
  sl.registerLazySingleton(() => GetCurrentLocation(sl()));
  
  // Repository
  sl.registerLazySingleton<LocationRepository>(
    () => LocationRepositoryImpl(locationDataSource: sl()),
  );
  
  // Data Sources
  sl.registerLazySingleton<LocationDataSource>(
    () => LocationDataSourceImpl(),
  );
}

/// ============================================
/// Main - Punto de entrada de la aplicación
/// ============================================
/// Este es el archivo principal que inicia la app.
/// 
/// Responsabilidades:
/// - Inicializar dependencias (inyección)
/// - Configurar BLoC providers globales
/// - Definir el tema de la aplicación
/// - Configurar el router de navegación

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'injection_container.dart' as di;

/// Función principal - punto de entrada
void main() async {
  // Asegurar que Flutter esté inicializado
  // Necesario para usar plugins antes de runApp
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar inyección de dependencias
  // Esto registra todos los servicios, repositorios y BLoCs
  await di.init();
  
  // Ejecutar la aplicación
  runApp(const MyApp());
}

/// Widget raíz de la aplicación
/// 
/// Configura:
/// - Providers de BLoC globales
/// - Tema de la aplicación
/// - Router de navegación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      // Proveedores de BLoC disponibles en toda la app
      providers: [
        // AuthBloc: Maneja el estado de autenticación global
        BlocProvider<AuthBloc>(
          create: (_) => di.sl<AuthBloc>()..add(AuthCheckRequested()),
        ),
      ],
      child: MaterialApp.router(
        // Configuración básica
        title: 'AppFirst',
        debugShowCheckedModeBanner: false,
        
        // Tema de la aplicación
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        
        // Configuración del router
        routerConfig: AppRouter.router,
      ),
    );
  }
}

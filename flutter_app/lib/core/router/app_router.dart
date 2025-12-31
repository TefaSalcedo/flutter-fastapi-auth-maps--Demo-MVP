/// ============================================
/// App Router - Navegación de la aplicación
/// ============================================
/// Configura las rutas usando go_router.
/// 
/// Características:
/// - Rutas declarativas
/// - Guards de autenticación
/// - Deep linking support

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/auth/presentation/pages/splash_page.dart';
import '../../features/maps/presentation/pages/home_page.dart';

class AppRouter {
  // Prevenir instanciación
  AppRouter._();
  
  // ==========================================
  // Nombres de rutas
  // ==========================================
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  
  // ==========================================
  // Configuración del router
  // ==========================================
  static final GoRouter router = GoRouter(
    initialLocation: splash,
    debugLogDiagnostics: true,
    
    // Redirección basada en estado de autenticación
    redirect: (context, state) {
      final authState = context.read<AuthBloc>().state;
      final isAuthenticated = authState is AuthAuthenticated;
      final isLoading = authState is AuthLoading || authState is AuthInitial;
      
      final isAuthRoute = state.matchedLocation == login || 
                          state.matchedLocation == register;
      final isSplash = state.matchedLocation == splash;
      
      // Si está cargando, mostrar splash
      if (isLoading && !isSplash) {
        return splash;
      }
      
      // Si no está autenticado y no está en ruta de auth, ir a login
      if (!isAuthenticated && !isAuthRoute && !isSplash) {
        return login;
      }
      
      // Si está autenticado y está en ruta de auth, ir a home
      if (isAuthenticated && (isAuthRoute || isSplash)) {
        return home;
      }
      
      return null; // No redireccionar
    },
    
    // Definición de rutas
    routes: [
      // Splash Screen
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      
      // Login
      GoRoute(
        path: login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      
      // Register
      GoRoute(
        path: register,
        name: 'register',
        builder: (context, state) => const RegisterPage(),
      ),
      
      // Home (con mapa)
      GoRoute(
        path: home,
        name: 'home',
        builder: (context, state) => const HomePage(),
      ),
    ],
    
    // Página de error
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Página no encontrada',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(state.uri.toString()),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(home),
              child: const Text('Ir al inicio'),
            ),
          ],
        ),
      ),
    ),
  );
}

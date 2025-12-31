/// ============================================
/// App Colors - Paleta de colores
/// ============================================
/// Define los colores principales de la aplicación.

import 'package:flutter/material.dart';

class AppColors {
  // Prevenir instanciación
  AppColors._();
  
  // ==========================================
  // Colores principales
  // ==========================================
  
  /// Color primario de la marca
  static const Color primary = Color(0xFF2196F3);
  
  /// Color secundario
  static const Color secondary = Color(0xFF03DAC6);
  
  /// Color de acento
  static const Color accent = Color(0xFFFF9800);
  
  // ==========================================
  // Colores semánticos
  // ==========================================
  
  /// Color de éxito
  static const Color success = Color(0xFF4CAF50);
  
  /// Color de advertencia
  static const Color warning = Color(0xFFFFC107);
  
  /// Color de error
  static const Color error = Color(0xFFF44336);
  
  /// Color de información
  static const Color info = Color(0xFF2196F3);
  
  // ==========================================
  // Colores de fondo
  // ==========================================
  
  /// Fondo claro
  static const Color backgroundLight = Color(0xFFF5F5F5);
  
  /// Fondo oscuro
  static const Color backgroundDark = Color(0xFF121212);
  
  /// Superficie clara
  static const Color surfaceLight = Color(0xFFFFFFFF);
  
  /// Superficie oscura
  static const Color surfaceDark = Color(0xFF1E1E1E);
  
  // ==========================================
  // Colores de texto
  // ==========================================
  
  /// Texto primario claro
  static const Color textPrimaryLight = Color(0xFF212121);
  
  /// Texto secundario claro
  static const Color textSecondaryLight = Color(0xFF757575);
  
  /// Texto primario oscuro
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  
  /// Texto secundario oscuro
  static const Color textSecondaryDark = Color(0xFFB3B3B3);
}

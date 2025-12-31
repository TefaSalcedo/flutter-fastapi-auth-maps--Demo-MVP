/// ============================================
/// Auth Text Field - Campo de texto reutilizable
/// ============================================
/// Widget personalizado para campos de formulario de auth.

import 'package:flutter/material.dart';

class AuthTextField extends StatelessWidget {
  /// Controlador del campo
  final TextEditingController controller;
  
  /// Etiqueta del campo
  final String label;
  
  /// Texto de ayuda
  final String? hint;
  
  /// Tipo de teclado
  final TextInputType? keyboardType;
  
  /// Si el texto debe ocultarse (contraseñas)
  final bool obscureText;
  
  /// Ícono al inicio del campo
  final IconData? prefixIcon;
  
  /// Widget al final del campo
  final Widget? suffixIcon;
  
  /// Función de validación
  final String? Function(String?)? validator;
  
  /// Si el campo está habilitado
  final bool enabled;
  
  /// Acción del teclado
  final TextInputAction? textInputAction;
  
  /// Callback al enviar
  final void Function(String)? onSubmitted;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.enabled = true,
    this.textInputAction,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      enabled: enabled,
      textInputAction: textInputAction,
      onFieldSubmitted: onSubmitted,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon,
      ),
      validator: validator,
    );
  }
}

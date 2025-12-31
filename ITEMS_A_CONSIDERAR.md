# 📋 Items a Considerar - Próxima Iteración

Este documento lista los puntos que requieren atención, decisiones o aclaraciones para futuras iteraciones del proyecto.

---

## 🔴 Críticos (Requieren acción antes de usar)

### 1. Flutter SDK no instalado

**Problema**: Flutter no está instalado en el sistema o no está en el PATH.

**Acción requerida**:

```bash
# Instalar Flutter
# Windows con Chocolatey:
choco install flutter

# O descargar manualmente de https://flutter.dev
```

Después de instalar, ejecutar en `flutter_app/`:

```bash
flutter pub get
flutter create . --org com.appfirst
```

### 2. Google Maps API Key

**Problema**: Se requiere una API Key de Google Maps para que los mapas funcionen.

**Acción requerida**:

1. Crear proyecto en [Google Cloud Console](https://console.cloud.google.com/)
2. Habilitar "Maps SDK for Android"
3. Crear API Key
4. Editar `flutter_app/android/app/src/main/AndroidManifest.xml`
5. Reemplazar `YOUR_GOOGLE_MAPS_API_KEY_HERE` con tu key

### 3. Archivos Android faltantes

**Problema**: Algunos archivos de configuración de Android no se crearon porque Flutter no está instalado.

**Acción requerida**: Después de instalar Flutter, ejecutar:

```bash
cd flutter_app
flutter create . --org com.appfirst --platforms android
```

Esto generará los archivos faltantes sin sobrescribir el código existente.

---

## 🟡 Importantes (Mejoras recomendadas)

### 4. Refresh automático de tokens

**Estado actual**: El refresh de tokens debe hacerse manualmente.

**Mejora sugerida**: Implementar un interceptor en Dio que:

- Detecte respuestas 401
- Intente refresh automáticamente
- Reintente el request original
- Haga logout si el refresh falla

### 5. Manejo de errores de red

**Estado actual**: Errores básicos manejados.

**Mejora sugerida**:

- Agregar retry automático para errores de red
- Mostrar UI de "sin conexión"
- Cachear datos para modo offline

### 6. Validación de contraseña más robusta

**Estado actual**: Solo se valida longitud mínima (8 caracteres).

**Mejora sugerida**: Agregar validaciones:

- Al menos una mayúscula
- Al menos un número
- Al menos un carácter especial

### 7. Rate limiting en backend

**Estado actual**: No hay rate limiting.

**Mejora sugerida**: Implementar rate limiting para:

- Endpoint de login (prevenir fuerza bruta)
- Endpoint de registro (prevenir spam)

---

## 🟢 Opcionales (Nice to have)

### 8. Tests automatizados

**Estado actual**: Estructura de tests creada pero sin tests implementados.

**Sugerencia**:

- Tests unitarios para casos de uso
- Tests de BLoC
- Tests de widgets
- Tests de integración de API

### 9. CI/CD Pipeline

**Sugerencia**: Configurar GitHub Actions para:

- Ejecutar tests en cada PR
- Build automático de APK
- Deploy automático del backend

### 10. Logging y monitoreo

**Sugerencia**:

- Agregar logging estructurado en backend
- Integrar Sentry o similar para crash reporting
- Métricas de uso

### 11. Internacionalización (i18n)

**Estado actual**: Textos hardcodeados en español.

**Sugerencia**: Implementar flutter_localizations para soporte multi-idioma.

### 12. Tema oscuro

**Estado actual**: Tema oscuro configurado pero no probado extensivamente.

**Sugerencia**: Revisar y ajustar colores del tema oscuro.

---

## ❓ Decisiones Pendientes

### 13. ¿Almacenar ubicaciones en backend?

**Pregunta**: ¿Se deben guardar las ubicaciones del usuario en el servidor?

**Consideraciones**:

- Privacidad del usuario
- Historial de ubicaciones
- Funcionalidades futuras (compartir ubicación, etc.)

### 14. ¿Implementar recuperación de contraseña?

**Pregunta**: ¿Se necesita flujo de "olvidé mi contraseña"?

**Consideraciones**:

- Requiere servicio de email
- Tokens de recuperación
- UI adicional

### 15. ¿Soporte para iOS?

**Estado actual**: Solo Android configurado.

**Pregunta**: ¿Se necesita soporte para iOS en el futuro?

**Consideraciones**:

- Requiere Mac para desarrollo
- Cuenta de desarrollador Apple ($99/año)
- Configuración adicional de Google Maps para iOS

### 16. ¿Base de datos local en Flutter?

**Pregunta**: ¿Se necesita persistencia local más allá de tokens?

**Opciones**:

- Hive (NoSQL, rápido)
- SQLite con drift
- SharedPreferences (actual, solo key-value)

---

## 🔧 Deuda Técnica

### 17. Migraciones de Alembic

**Estado actual**: Las tablas se crean automáticamente con `create_all()`.

**Mejora**: Configurar migraciones de Alembic para:

- Control de versiones del esquema
- Rollback de cambios
- Despliegue en producción

### 18. Variables de entorno en Flutter

**Estado actual**: URL del backend hardcodeada.

**Mejora**: Usar flutter_dotenv o similar para:

- Diferentes URLs por ambiente
- Configuración sin recompilar

### 19. Manejo de permisos más robusto

**Estado actual**: Permisos de ubicación manejados básicamente.

**Mejora**:

- UI explicativa antes de pedir permisos
- Manejo de "no volver a preguntar"
- Deep link a configuración del sistema

---

## 📝 Notas Adicionales

- El proyecto está estructurado para escalar fácilmente
- La arquitectura permite agregar nuevas features sin modificar código existente
- Se recomienda revisar la documentación en `/docs` antes de continuar
- Para producción, cambiar todas las claves secretas y restringir CORS

---

## Prioridad Sugerida

1. **Inmediato**: Items 1, 2, 3 (críticos para ejecutar)
2. **Corto plazo**: Items 4, 5, 6, 7 (mejoras de seguridad y UX)
3. **Mediano plazo**: Items 8, 9, 10 (calidad y mantenibilidad)
4. **Largo plazo**: Items 11-19 (features adicionales y optimizaciones)

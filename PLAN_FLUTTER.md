# 📱 Plan de Desarrollo - Flutter App (appFirst)

## Visión General
Aplicación móvil Android con autenticación de usuarios y mapas interactivos, siguiendo Clean Architecture.

---

## 🏗️ Arquitectura: Clean Architecture + BLoC

```
lib/
├── core/                    # Utilidades compartidas
│   ├── constants/           # Constantes de la app
│   ├── errors/              # Manejo de errores y excepciones
│   ├── network/             # Cliente HTTP, interceptores
│   ├── theme/               # Temas y estilos
│   └── utils/               # Helpers y utilidades
│
├── features/                # Funcionalidades por módulo
│   ├── auth/                # Autenticación
│   │   ├── data/            # Capa de datos
│   │   │   ├── datasources/ # Fuentes de datos (API, local)
│   │   │   ├── models/      # Modelos de datos (JSON)
│   │   │   └── repositories/# Implementación de repositorios
│   │   ├── domain/          # Capa de dominio
│   │   │   ├── entities/    # Entidades de negocio
│   │   │   ├── repositories/# Contratos de repositorios
│   │   │   └── usecases/    # Casos de uso
│   │   └── presentation/    # Capa de presentación
│   │       ├── bloc/        # BLoC para estado
│   │       ├── pages/       # Pantallas
│   │       └── widgets/     # Widgets específicos
│   │
│   └── maps/                # Funcionalidad de mapas
│       ├── data/
│       ├── domain/
│       └── presentation/
│
├── injection_container.dart # Inyección de dependencias
└── main.dart                # Punto de entrada
```

---

## 📋 Fases de Implementación

### **FASE 1: Configuración Base** ✅
| Tarea | Descripción | Prioridad |
|-------|-------------|-----------|
| 1.1 | Crear proyecto Flutter | Alta |
| 1.2 | Configurar pubspec.yaml con dependencias | Alta |
| 1.3 | Crear estructura de carpetas | Alta |
| 1.4 | Configurar tema y constantes | Media |
| 1.5 | Configurar cliente HTTP (Dio) | Alta |

**Dependencias principales:**
- `flutter_bloc` - Manejo de estado
- `dio` - Cliente HTTP
- `get_it` - Inyección de dependencias
- `flutter_secure_storage` - Almacenamiento seguro de tokens
- `google_maps_flutter` - Mapas de Google
- `equatable` - Comparación de objetos
- `dartz` - Programación funcional (Either)

### **FASE 2: Autenticación** 
| Tarea | Descripción | Prioridad |
|-------|-------------|-----------|
| 2.1 | Crear entidades User y AuthToken | Alta |
| 2.2 | Implementar datasources (API + Local) | Alta |
| 2.3 | Crear repositorio de autenticación | Alta |
| 2.4 | Implementar casos de uso (Login, Register, Logout) | Alta |
| 2.5 | Crear AuthBloc con estados y eventos | Alta |
| 2.6 | Diseñar pantallas Login y Register | Alta |
| 2.7 | Implementar persistencia de sesión | Alta |

### **FASE 3: Mapas**
| Tarea | Descripción | Prioridad |
|-------|-------------|-----------|
| 3.1 | Configurar Google Maps API Key | Alta |
| 3.2 | Crear entidad Location | Media |
| 3.3 | Implementar servicio de geolocalización | Alta |
| 3.4 | Crear MapBloc para estado del mapa | Alta |
| 3.5 | Diseñar pantalla principal con mapa | Alta |
| 3.6 | Agregar marcadores y controles | Media |

### **FASE 4: Navegación y UX**
| Tarea | Descripción | Prioridad |
|-------|-------------|-----------|
| 4.1 | Configurar rutas con go_router | Alta |
| 4.2 | Implementar guards de autenticación | Alta |
| 4.3 | Crear splash screen | Media |
| 4.4 | Agregar manejo de errores global | Alta |
| 4.5 | Implementar loading states | Media |

### **FASE 5: Testing y Refinamiento**
| Tarea | Descripción | Prioridad |
|-------|-------------|-----------|
| 5.1 | Tests unitarios de casos de uso | Alta |
| 5.2 | Tests de BLoCs | Alta |
| 5.3 | Tests de widgets | Media |
| 5.4 | Optimización de rendimiento | Media |

---

## 🔧 Configuración Android Requerida

### `android/app/src/main/AndroidManifest.xml`
```xml
<!-- Permisos necesarios -->
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>

<!-- API Key de Google Maps (dentro de <application>) -->
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="TU_API_KEY_AQUI"/>
```

### `android/app/build.gradle`
```gradle
android {
    compileSdkVersion 34
    
    defaultConfig {
        minSdkVersion 21  // Mínimo para Google Maps
        targetSdkVersion 34
    }
}
```

---

## 📦 Dependencias (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # State Management
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  
  # Networking
  dio: ^5.4.0
  
  # Dependency Injection
  get_it: ^7.6.4
  
  # Storage
  flutter_secure_storage: ^9.0.0
  shared_preferences: ^2.2.2
  
  # Maps & Location
  google_maps_flutter: ^2.5.0
  geolocator: ^10.1.0
  
  # Functional Programming
  dartz: ^0.10.1
  
  # Navigation
  go_router: ^13.0.0
  
  # UI
  flutter_spinkit: ^5.2.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  bloc_test: ^9.1.5
  mocktail: ^1.0.1
```

---

## 🎯 Convenciones de Código

### Nombres de archivos
- `snake_case` para archivos: `user_entity.dart`, `auth_bloc.dart`
- Sufijos descriptivos: `_entity`, `_model`, `_bloc`, `_page`, `_widget`

### Nombres de clases
- `PascalCase`: `UserEntity`, `AuthBloc`, `LoginPage`
- BLoC Events: `AuthEvent`, `LoginRequested`, `LogoutRequested`
- BLoC States: `AuthState`, `AuthLoading`, `AuthAuthenticated`

### Estructura de imports
```dart
// 1. Dart SDK
import 'dart:async';

// 2. Flutter
import 'package:flutter/material.dart';

// 3. Paquetes externos
import 'package:flutter_bloc/flutter_bloc.dart';

// 4. Imports del proyecto (relativos)
import '../domain/entities/user_entity.dart';
```

---

## 📊 Flujo de Datos

```
┌─────────────┐     ┌─────────────┐     ┌─────────────┐
│   UI/Page   │────▶│    BLoC     │────▶│   UseCase   │
└─────────────┘     └─────────────┘     └─────────────┘
       ▲                                       │
       │                                       ▼
       │            ┌─────────────┐     ┌─────────────┐
       └────────────│   State     │◀────│ Repository  │
                    └─────────────┘     └─────────────┘
                                               │
                                               ▼
                                        ┌─────────────┐
                                        │ DataSource  │
                                        └─────────────┘
```

---

## ✅ Checklist de Completitud

- [ ] Estructura de carpetas creada
- [ ] Dependencias instaladas
- [ ] Cliente HTTP configurado
- [ ] Entidades de dominio definidas
- [ ] Repositorios implementados
- [ ] Casos de uso creados
- [ ] BLoCs implementados
- [ ] Pantallas diseñadas
- [ ] Navegación configurada
- [ ] Mapas integrados
- [ ] Sesión persistente
- [ ] Manejo de errores
- [ ] Documentación completa

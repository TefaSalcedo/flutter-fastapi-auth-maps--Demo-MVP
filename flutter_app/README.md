# 📱 AppFirst - Flutter App

Aplicación móvil Android con autenticación de usuarios y mapas interactivos.

## 📋 Tabla de Contenidos

- [Requisitos](#requisitos)
- [Configuración Inicial](#configuración-inicial)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Arquitectura](#arquitectura)
- [Ejecución](#ejecución)
- [Configuración de Google Maps](#configuración-de-google-maps)

## 📦 Requisitos

- **Flutter SDK** 3.2.0 o superior
- **Dart SDK** 3.2.0 o superior
- **Android Studio** o VS Code con extensiones Flutter
- **Android SDK** con API level 21+ (Android 5.0+)
- **Google Maps API Key** (ver sección de configuración)

## 🚀 Configuración Inicial

### 1. Instalar Flutter

Si no tienes Flutter instalado:

```bash
# Windows (con Chocolatey)
choco install flutter

# O descarga desde https://flutter.dev/docs/get-started/install
```

### 2. Verificar instalación

```bash
flutter doctor
```

### 3. Instalar dependencias

```bash
cd flutter_app
flutter pub get
```

### 4. Configurar Google Maps API Key

Ver sección [Configuración de Google Maps](#configuración-de-google-maps).

### 5. Ejecutar la app

```bash
# En emulador o dispositivo conectado
flutter run
```

## 📁 Estructura del Proyecto

```
lib/
├── core/                          # Utilidades compartidas
│   ├── constants/                 # Constantes (API URLs, keys)
│   ├── errors/                    # Failures y Exceptions
│   ├── network/                   # Cliente HTTP, interceptores
│   ├── router/                    # Configuración de navegación
│   ├── theme/                     # Temas y colores
│   └── utils/                     # Helpers (validadores)
│
├── features/                      # Funcionalidades por módulo
│   ├── auth/                      # Autenticación
│   │   ├── data/                  # Capa de datos
│   │   │   ├── datasources/       # API y almacenamiento local
│   │   │   ├── models/            # Modelos JSON
│   │   │   └── repositories/      # Implementación repos
│   │   ├── domain/                # Capa de dominio
│   │   │   ├── entities/          # Entidades de negocio
│   │   │   ├── repositories/      # Contratos
│   │   │   └── usecases/          # Casos de uso
│   │   └── presentation/          # Capa de presentación
│   │       ├── bloc/              # BLoC (estado)
│   │       ├── pages/             # Pantallas
│   │       └── widgets/           # Widgets
│   │
│   └── maps/                      # Funcionalidad de mapas
│       ├── data/
│       ├── domain/
│       └── presentation/
│
├── injection_container.dart       # Inyección de dependencias
└── main.dart                      # Punto de entrada
```

## 🏗️ Arquitectura

### Clean Architecture + BLoC

La app sigue **Clean Architecture** con 3 capas:

1. **Presentation**: UI, BLoCs, Widgets
2. **Domain**: Entidades, Casos de uso, Contratos de repositorios
3. **Data**: Modelos, DataSources, Implementación de repositorios

### Flujo de datos

```
UI → BLoC → UseCase → Repository → DataSource → API/Local
```

### Manejo de estado

Usamos **BLoC** (Business Logic Component):

- Eventos: Acciones del usuario
- Estados: Estado actual de la UI
- BLoC: Transforma eventos en estados

### Inyección de dependencias

Usamos **GetIt** como service locator para:

- Desacoplar clases de sus dependencias
- Facilitar testing
- Centralizar creación de objetos

## 🗺️ Configuración de Google Maps

### 1. Obtener API Key

1. Ve a [Google Cloud Console](https://console.cloud.google.com/)
2. Crea un proyecto nuevo o selecciona uno existente
3. Ve a **APIs y Servicios** > **Biblioteca**
4. Busca y habilita **Maps SDK for Android**
5. Ve a **Credenciales** > **Crear credenciales** > **Clave de API**
6. (Opcional) Restringe la key a tu app

### 2. Configurar en la app

Edita `android/app/src/main/AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="TU_API_KEY_AQUI"/>
```

### 3. Restricciones recomendadas

En Google Cloud Console, restringe tu API Key:

- **Restricción de aplicación**: Apps de Android
- **Nombre del paquete**: `com.appfirst.app_first`
- **Huella digital SHA-1**: (obtener con `keytool`)

## 🔧 Comandos útiles

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# Ejecutar en modo release
flutter run --release

# Compilar APK
flutter build apk

# Compilar App Bundle (para Play Store)
flutter build appbundle

# Limpiar build
flutter clean

# Analizar código
flutter analyze

# Ejecutar tests
flutter test
```

## 🔌 Conexión con Backend

La app se conecta al backend FastAPI. Configura la URL en:

`lib/core/constants/api_constants.dart`

```dart
// Para emulador Android
static const String baseUrl = 'http://10.0.2.2:8000';

// Para dispositivo físico (usa tu IP local)
static const String baseUrl = 'http://192.168.1.X:8000';
```

## 📝 Notas importantes

- El backend debe estar corriendo antes de usar la app
- En emulador Android, `localhost` es `10.0.2.2`
- Los tokens se almacenan de forma segura con `flutter_secure_storage`
- La app requiere permisos de ubicación para el mapa

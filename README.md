# 🚀 AppFirst - Demo MVP

Proyecto demo completo con aplicación móvil Flutter y backend FastAPI.

## 📋 Descripción

Este proyecto es un MVP (Minimum Viable Product) que demuestra:

- **Autenticación de usuarios** (registro, login, sesión)
- **Integración de mapas** con Google Maps
- **Arquitectura profesional** (Clean Architecture + BLoC)
- **Backend robusto** con FastAPI y PostgreSQL

## 📁 Estructura del Proyecto

```
appFirst/
├── flutter_app/          # Aplicación móvil Flutter (Android)
├── backend/              # API REST con FastAPI
├── docs/                 # Documentación detallada
├── PLAN_FLUTTER.md       # Plan de desarrollo Flutter
├── PLAN_FASTAPI.md       # Plan de desarrollo Backend
└── README.md             # Este archivo
```

## 🚀 Inicio Rápido

### 1. Iniciar el Backend

```bash
cd backend
docker-compose up -d
```

El backend estará en: http://localhost:8000
Documentación API: http://localhost:8000/docs

### 2. Configurar Flutter

```bash
cd flutter_app

# Instalar dependencias
flutter pub get

# Configurar Google Maps API Key en:
# android/app/src/main/AndroidManifest.xml

# Ejecutar
flutter run
```

## 📚 Documentación

- [Guía de Instalación](docs/INSTALLATION.md)
- [Arquitectura del Proyecto](docs/ARCHITECTURE.md)
- [Guía de API](docs/API_GUIDE.md)
- [Plan Flutter](PLAN_FLUTTER.md)
- [Plan FastAPI](PLAN_FASTAPI.md)

## 🛠️ Tecnologías

### Frontend (Flutter)

- Flutter 3.2+
- BLoC (manejo de estado)
- GetIt (inyección de dependencias)
- Dio (cliente HTTP)
- Google Maps Flutter
- Geolocator

### Backend (FastAPI)

- FastAPI
- SQLAlchemy (ORM)
- PostgreSQL
- JWT (autenticación)
- Docker & Docker Compose

## 📱 Características

### Autenticación

- ✅ Registro de usuarios
- ✅ Inicio de sesión
- ✅ Tokens JWT (access + refresh)
- ✅ Persistencia de sesión
- ✅ Cierre de sesión

### Mapas

- ✅ Visualización de Google Maps
- ✅ Ubicación actual del usuario
- ✅ Marcadores en el mapa
- ✅ Controles de navegación

## 🔧 Requisitos

- **Flutter SDK** 3.2.0+
- **Docker** y **Docker Compose**
- **Android Studio** o VS Code
- **Google Maps API Key**

## 📝 Notas

Este es un proyecto educativo/demo. Para producción:

- Cambiar `SECRET_KEY` del backend
- Restringir CORS
- Usar HTTPS
- Configurar variables de entorno seguras
- Restringir Google Maps API Key

## 📄 Licencia

MIT License - Libre para uso educativo y comercial.

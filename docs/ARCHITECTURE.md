# 🏗️ Arquitectura del Proyecto

Documentación detallada de la arquitectura y decisiones técnicas.

## Visión General

```
┌─────────────────────────────────────────────────────────────┐
│                     FLUTTER APP                              │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                 PRESENTATION                         │    │
│  │  Pages ←→ BLoC ←→ Widgets                           │    │
│  └─────────────────────────────────────────────────────┘    │
│                          ↓                                   │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                   DOMAIN                             │    │
│  │  UseCases ←→ Entities ←→ Repository Contracts       │    │
│  └─────────────────────────────────────────────────────┘    │
│                          ↓                                   │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                    DATA                              │    │
│  │  Repositories ←→ DataSources ←→ Models              │    │
│  └─────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
                           ↓
                      HTTP/HTTPS
                           ↓
┌─────────────────────────────────────────────────────────────┐
│                    FASTAPI BACKEND                           │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                    API LAYER                         │    │
│  │  Routers ←→ Endpoints ←→ Dependencies               │    │
│  └─────────────────────────────────────────────────────┘    │
│                          ↓                                   │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                 SERVICE LAYER                        │    │
│  │  Services ←→ Business Logic                         │    │
│  └─────────────────────────────────────────────────────┘    │
│                          ↓                                   │
│  ┌─────────────────────────────────────────────────────┐    │
│  │                  DATA LAYER                          │    │
│  │  Repositories ←→ Models ←→ Schemas                  │    │
│  └─────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
                           ↓
                      PostgreSQL
```

---

## Flutter - Clean Architecture

### ¿Por qué Clean Architecture?

1. **Separación de responsabilidades**: Cada capa tiene un propósito específico
2. **Testabilidad**: Fácil de mockear dependencias
3. **Mantenibilidad**: Cambios en una capa no afectan otras
4. **Escalabilidad**: Fácil agregar nuevas features

### Capas

#### 1. Presentation Layer

**Responsabilidad**: UI y manejo de estado

```
presentation/
├── bloc/           # BLoC (eventos, estados, lógica)
├── pages/          # Pantallas completas
└── widgets/        # Componentes reutilizables
```

**Componentes**:

- **Pages**: Pantallas de la app (LoginPage, HomePage)
- **Widgets**: Componentes UI reutilizables
- **BLoC**: Maneja el estado y lógica de presentación

#### 2. Domain Layer

**Responsabilidad**: Lógica de negocio pura

```
domain/
├── entities/       # Objetos de negocio
├── repositories/   # Contratos (interfaces)
└── usecases/       # Casos de uso
```

**Componentes**:

- **Entities**: Objetos de negocio sin dependencias externas
- **Repositories**: Interfaces que definen operaciones disponibles
- **Use Cases**: Una operación de negocio específica

#### 3. Data Layer

**Responsabilidad**: Obtención y persistencia de datos

```
data/
├── datasources/    # Fuentes de datos (API, local)
├── models/         # Modelos con serialización
└── repositories/   # Implementación de contratos
```

**Componentes**:

- **Models**: Extienden entities con fromJson/toJson
- **DataSources**: Acceso a API o almacenamiento local
- **Repositories**: Implementan los contratos del dominio

---

## Manejo de Estado - BLoC

### ¿Por qué BLoC?

1. **Predecible**: Estado inmutable, flujo unidireccional
2. **Testeable**: Fácil de probar eventos y estados
3. **Escalable**: Separa UI de lógica de negocio
4. **Reactivo**: UI se actualiza automáticamente

### Flujo

```
┌─────────┐     ┌─────────┐     ┌─────────┐
│  Event  │────▶│  BLoC   │────▶│  State  │
└─────────┘     └─────────┘     └─────────┘
     ▲                               │
     │                               ▼
     │                          ┌─────────┐
     └──────────────────────────│   UI    │
                                └─────────┘
```

### Ejemplo: AuthBloc

```dart
// Evento: Usuario quiere hacer login
class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
}

// Estado: Usuario autenticado
class AuthAuthenticated extends AuthState {
  final UserEntity user;
}

// BLoC: Transforma evento en estado
Future<void> _onLoginRequested(event, emit) async {
  emit(AuthLoading());
  final result = await loginUser(params);
  result.fold(
    (failure) => emit(AuthError(failure.message)),
    (tokens) => emit(AuthAuthenticated(user)),
  );
}
```

---

## Inyección de Dependencias - GetIt

### ¿Por qué GetIt?

1. **Simple**: API sencilla y directa
2. **Rápido**: Sin reflexión, muy performante
3. **Flexible**: Soporta singletons, factories, lazy loading

### Tipos de registro

```dart
// Singleton: Una instancia para toda la app
sl.registerLazySingleton(() => ApiClient());

// Factory: Nueva instancia cada vez
sl.registerFactory(() => AuthBloc(loginUser: sl()));
```

### Uso

```dart
// En cualquier parte de la app
final authBloc = sl<AuthBloc>();
```

---

## Backend - Layered Architecture

### Capas

```
app/
├── api/            # Endpoints y routing
├── core/           # Configuración y seguridad
├── db/             # Base de datos
├── models/         # Modelos SQLAlchemy
├── schemas/        # Schemas Pydantic
├── repositories/   # Acceso a datos
└── services/       # Lógica de negocio
```

### Flujo de Request

```
Request → Router → Endpoint → Service → Repository → Database
                                ↓
Response ← Endpoint ← Service ← Repository ← Database
```

---

## Autenticación - JWT

### Flujo

```
1. Usuario envía credenciales
2. Backend valida y genera tokens
3. Cliente almacena tokens de forma segura
4. Cliente envía access_token en cada request
5. Cuando expira, usa refresh_token para renovar
```

### Tokens

| Token         | Duración | Uso                          |
| ------------- | -------- | ---------------------------- |
| Access Token  | 30 min   | Autenticar requests          |
| Refresh Token | 7 días   | Obtener nuevos access tokens |

---

## Decisiones Técnicas

### Flutter

| Decisión  | Alternativas         | Razón                                   |
| --------- | -------------------- | --------------------------------------- |
| BLoC      | Provider, Riverpod   | Más estructura, mejor para apps grandes |
| GetIt     | Injectable, Riverpod | Simple, sin code generation             |
| Dio       | http                 | Interceptores, mejor manejo de errores  |
| go_router | Navigator 2.0        | Declarativo, deep linking               |
| dartz     | fpdart               | Either para manejo funcional de errores |

### Backend

| Decisión   | Alternativas       | Razón                                   |
| ---------- | ------------------ | --------------------------------------- |
| FastAPI    | Flask, Django      | Async, tipado, documentación automática |
| SQLAlchemy | Tortoise, SQLModel | Maduro, bien documentado                |
| PostgreSQL | MySQL, SQLite      | Robusto, features avanzadas             |
| JWT        | Sessions           | Stateless, escalable                    |
| Docker     | Instalación local  | Reproducible, fácil despliegue          |

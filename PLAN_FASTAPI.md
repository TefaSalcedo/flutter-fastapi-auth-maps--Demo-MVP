# 🚀 Plan de Desarrollo - FastAPI Backend

## Visión General

API REST para autenticación de usuarios con JWT, diseñada para servir a la aplicación Flutter.

---

## 🏗️ Arquitectura: Layered Architecture

```
backend/
├── app/
│   ├── api/                    # Capa de API
│   │   └── v1/                 # Versionado de endpoints
│   │       ├── endpoints/      # Rutas por recurso
│   │       │   ├── auth.py     # Login, Register, Refresh
│   │       │   └── users.py    # CRUD de usuarios
│   │       └── router.py       # Router principal v1
│   │
│   ├── core/                   # Configuración central
│   │   ├── config.py           # Variables de entorno
│   │   ├── security.py         # JWT, hashing passwords
│   │   └── exceptions.py       # Excepciones personalizadas
│   │
│   ├── db/                     # Base de datos
│   │   ├── base.py             # Base declarativa SQLAlchemy
│   │   ├── session.py          # Sesión de BD
│   │   └── init_db.py          # Inicialización
│   │
│   ├── models/                 # Modelos SQLAlchemy (ORM)
│   │   └── user.py             # Modelo User
│   │
│   ├── schemas/                # Schemas Pydantic (validación)
│   │   ├── user.py             # UserCreate, UserResponse, etc.
│   │   └── token.py            # Token schemas
│   │
│   ├── services/               # Lógica de negocio
│   │   └── user_service.py     # Operaciones de usuario
│   │
│   ├── repositories/           # Acceso a datos
│   │   └── user_repository.py  # CRUD de usuario
│   │
│   └── main.py                 # Punto de entrada
│
├── alembic/                    # Migraciones de BD
│   ├── versions/               # Archivos de migración
│   └── env.py                  # Configuración Alembic
│
├── tests/                      # Tests
│   ├── conftest.py             # Fixtures
│   └── test_auth.py            # Tests de autenticación
│
├── .env                        # Variables de entorno (NO commitear)
├── .env.example                # Ejemplo de variables
├── alembic.ini                 # Config de Alembic
├── docker-compose.yml          # Docker Compose
├── Dockerfile                  # Dockerfile del backend
├── requirements.txt            # Dependencias Python
└── README.md                   # Documentación
```

---

## 📋 Fases de Implementación

### **FASE 1: Configuración del Entorno** ✅

| Tarea | Descripción                         | Prioridad |
| ----- | ----------------------------------- | --------- |
| 1.1   | Crear estructura de carpetas        | Alta      |
| 1.2   | Configurar Docker y Docker Compose  | Alta      |
| 1.3   | Configurar PostgreSQL en Docker     | Alta      |
| 1.4   | Crear requirements.txt              | Alta      |
| 1.5   | Configurar variables de entorno     | Alta      |
| 1.6   | Configurar Alembic para migraciones | Alta      |

### **FASE 2: Modelos y Base de Datos**

| Tarea | Descripción                         | Prioridad |
| ----- | ----------------------------------- | --------- |
| 2.1   | Crear modelo User con SQLAlchemy    | Alta      |
| 2.2   | Configurar sesión de base de datos  | Alta      |
| 2.3   | Crear migración inicial             | Alta      |
| 2.4   | Implementar repositorio de usuarios | Alta      |

### **FASE 3: Autenticación JWT**

| Tarea | Descripción                                  | Prioridad |
| ----- | -------------------------------------------- | --------- |
| 3.1   | Implementar hashing de contraseñas (bcrypt)  | Alta      |
| 3.2   | Crear funciones de generación/validación JWT | Alta      |
| 3.3   | Implementar dependency de usuario actual     | Alta      |
| 3.4   | Crear middleware de autenticación            | Alta      |

### **FASE 4: Endpoints de API**

| Tarea | Descripción                   | Prioridad |
| ----- | ----------------------------- | --------- |
| 4.1   | POST /api/v1/auth/register    | Alta      |
| 4.2   | POST /api/v1/auth/login       | Alta      |
| 4.3   | POST /api/v1/auth/refresh     | Alta      |
| 4.4   | GET /api/v1/users/me          | Alta      |
| 4.5   | PUT /api/v1/users/me          | Media     |
| 4.6   | Documentación OpenAPI/Swagger | Alta      |

### **FASE 5: Manejo de Errores y Validación**

| Tarea | Descripción                         | Prioridad |
| ----- | ----------------------------------- | --------- |
| 5.1   | Crear excepciones personalizadas    | Alta      |
| 5.2   | Implementar handlers de excepciones | Alta      |
| 5.3   | Validación con Pydantic             | Alta      |
| 5.4   | Respuestas HTTP estandarizadas      | Alta      |

### **FASE 6: Testing**

| Tarea | Descripción                | Prioridad |
| ----- | -------------------------- | --------- |
| 6.1   | Configurar pytest          | Media     |
| 6.2   | Tests de endpoints de auth | Media     |
| 6.3   | Tests de servicios         | Media     |

---

## 🔌 Endpoints de la API

### Autenticación (`/api/v1/auth`)

| Método | Endpoint    | Descripción             | Auth |
| ------ | ----------- | ----------------------- | ---- |
| POST   | `/register` | Registrar nuevo usuario | No   |
| POST   | `/login`    | Iniciar sesión          | No   |
| POST   | `/refresh`  | Renovar access token    | Sí   |
| POST   | `/logout`   | Cerrar sesión           | Sí   |

### Usuarios (`/api/v1/users`)

| Método | Endpoint | Descripción           | Auth |
| ------ | -------- | --------------------- | ---- |
| GET    | `/me`    | Obtener perfil actual | Sí   |
| PUT    | `/me`    | Actualizar perfil     | Sí   |

---

## 📦 Dependencias (requirements.txt)

```txt
# Framework
fastapi==0.109.0
uvicorn[standard]==0.27.0

# Base de datos
sqlalchemy==2.0.25
psycopg2-binary==2.9.9
alembic==1.13.1

# Validación
pydantic==2.5.3
pydantic-settings==2.1.0
email-validator==2.1.0

# Seguridad
python-jose[cryptography]==3.3.0
passlib[bcrypt]==1.7.4
python-multipart==0.0.6

# Utilidades
python-dotenv==1.0.0

# Testing
pytest==7.4.4
pytest-asyncio==0.23.3
httpx==0.26.0
```

---

## 🐳 Docker Configuration

### docker-compose.yml

```yaml
version: "3.8"

services:
  db:
    image: postgres:15-alpine
    environment:
      POSTGRES_USER: ${DB_USER}
      POSTGRES_PASSWORD: ${DB_PASSWORD}
      POSTGRES_DB: ${DB_NAME}
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U ${DB_USER}"]
      interval: 5s
      timeout: 5s
      retries: 5

  backend:
    build: .
    ports:
      - "8000:8000"
    environment:
      - DATABASE_URL=postgresql://${DB_USER}:${DB_PASSWORD}@db:5432/${DB_NAME}
    depends_on:
      db:
        condition: service_healthy
    volumes:
      - .:/app

volumes:
  postgres_data:
```

---

## 🔐 Esquema de Autenticación JWT

```
┌─────────────┐                    ┌─────────────┐
│   Cliente   │                    │   Backend   │
└──────┬──────┘                    └──────┬──────┘
       │                                  │
       │  POST /auth/login                │
       │  {email, password}               │
       │─────────────────────────────────▶│
       │                                  │ Validar credenciales
       │                                  │ Generar tokens
       │  {access_token, refresh_token}   │
       │◀─────────────────────────────────│
       │                                  │
       │  GET /users/me                   │
       │  Authorization: Bearer {token}   │
       │─────────────────────────────────▶│
       │                                  │ Validar JWT
       │  {user_data}                     │
       │◀─────────────────────────────────│
       │                                  │
       │  POST /auth/refresh              │
       │  {refresh_token}                 │
       │─────────────────────────────────▶│
       │                                  │ Validar refresh
       │  {new_access_token}              │ Generar nuevo access
       │◀─────────────────────────────────│
```

### Tokens

- **Access Token**: Corta duración (15-30 min), usado para autenticar requests
- **Refresh Token**: Larga duración (7 días), usado para obtener nuevos access tokens

---

## 📊 Modelo de Datos

### User

```python
class User:
    id: UUID (PK)
    email: str (unique, indexed)
    hashed_password: str
    full_name: str
    is_active: bool (default: True)
    is_superuser: bool (default: False)
    created_at: datetime
    updated_at: datetime
```

---

## 🎯 Códigos HTTP Utilizados

| Código | Significado   | Uso                 |
| ------ | ------------- | ------------------- |
| 200    | OK            | Operación exitosa   |
| 201    | Created       | Recurso creado      |
| 400    | Bad Request   | Datos inválidos     |
| 401    | Unauthorized  | No autenticado      |
| 403    | Forbidden     | Sin permisos        |
| 404    | Not Found     | Recurso no existe   |
| 409    | Conflict      | Email ya registrado |
| 422    | Unprocessable | Error de validación |
| 500    | Server Error  | Error interno       |

---

## 🔧 Variables de Entorno (.env)

```env
# Database
DB_USER=postgres
DB_PASSWORD=your_secure_password
DB_NAME=appfirst_db
DB_HOST=localhost
DB_PORT=5432
DATABASE_URL=postgresql://postgres:your_secure_password@localhost:5432/appfirst_db

# JWT
SECRET_KEY=your-super-secret-key-change-in-production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=30
REFRESH_TOKEN_EXPIRE_DAYS=7

# App
DEBUG=True
API_V1_PREFIX=/api/v1
PROJECT_NAME=AppFirst API
```

---

## ✅ Checklist de Completitud

- [ ] Docker y Docker Compose configurados
- [ ] PostgreSQL funcionando
- [ ] Modelo User creado
- [ ] Migraciones ejecutadas
- [ ] JWT implementado
- [ ] Endpoint register funcional
- [ ] Endpoint login funcional
- [ ] Endpoint refresh funcional
- [ ] Endpoint /users/me funcional
- [ ] Manejo de errores
- [ ] Documentación Swagger
- [ ] Tests básicos
- [ ] README completo

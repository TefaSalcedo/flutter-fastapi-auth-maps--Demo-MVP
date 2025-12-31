# 🚀 AppFirst Backend

Backend API para la aplicación móvil AppFirst, construido con FastAPI y PostgreSQL.

## 📋 Tabla de Contenidos

- [Requisitos](#requisitos)
- [Inicio Rápido](#inicio-rápido)
- [Estructura del Proyecto](#estructura-del-proyecto)
- [Endpoints de la API](#endpoints-de-la-api)
- [Autenticación](#autenticación)
- [Desarrollo](#desarrollo)
- [Migraciones](#migraciones)

## 📦 Requisitos

- **Docker** y **Docker Compose** (recomendado)
- O Python 3.11+ y PostgreSQL 15+

## 🚀 Inicio Rápido

### Con Docker (Recomendado)

```bash
# 1. Clonar y entrar al directorio
cd backend

# 2. Copiar variables de entorno
cp .env.example .env

# 3. Iniciar servicios
docker-compose up -d

# 4. Ver logs
docker-compose logs -f backend
```

La API estará disponible en: **http://localhost:8000**

Documentación Swagger: **http://localhost:8000/docs**

### Sin Docker

```bash
# 1. Crear entorno virtual
python -m venv venv
source venv/bin/activate  # Linux/Mac
# o: venv\Scripts\activate  # Windows

# 2. Instalar dependencias
pip install -r requirements.txt

# 3. Configurar PostgreSQL y variables de entorno
cp .env.example .env
# Editar .env con tu configuración de BD

# 4. Ejecutar
uvicorn app.main:app --reload
```

## 📁 Estructura del Proyecto

```
backend/
├── app/
│   ├── api/                 # Endpoints de la API
│   │   ├── deps.py          # Dependencies (auth, db)
│   │   └── v1/
│   │       ├── endpoints/
│   │       │   ├── auth.py  # Login, register, refresh
│   │       │   └── users.py # Perfil de usuario
│   │       └── router.py    # Router principal
│   │
│   ├── core/                # Configuración central
│   │   ├── config.py        # Variables de entorno
│   │   ├── security.py      # JWT y hashing
│   │   └── exceptions.py    # Excepciones custom
│   │
│   ├── db/                  # Base de datos
│   │   ├── base.py          # Base SQLAlchemy
│   │   └── session.py       # Sesión de BD
│   │
│   ├── models/              # Modelos ORM
│   │   └── user.py          # Modelo User
│   │
│   ├── repositories/        # Acceso a datos
│   │   └── user_repository.py
│   │
│   ├── schemas/             # Schemas Pydantic
│   │   ├── user.py          # UserCreate, UserResponse
│   │   └── token.py         # Token schemas
│   │
│   ├── services/            # Lógica de negocio
│   │   └── auth_service.py
│   │
│   └── main.py              # Punto de entrada
│
├── alembic/                 # Migraciones
├── docker-compose.yml
├── Dockerfile
├── requirements.txt
└── README.md
```

## 🔌 Endpoints de la API

### Autenticación (`/api/v1/auth`)

| Método | Endpoint    | Descripción       | Auth |
| ------ | ----------- | ----------------- | ---- |
| POST   | `/register` | Registrar usuario | ❌   |
| POST   | `/login`    | Iniciar sesión    | ❌   |
| POST   | `/refresh`  | Renovar tokens    | ❌   |

### Usuarios (`/api/v1/users`)

| Método | Endpoint | Descripción       | Auth |
| ------ | -------- | ----------------- | ---- |
| GET    | `/me`    | Obtener perfil    | ✅   |
| PUT    | `/me`    | Actualizar perfil | ✅   |

### Otros

| Método | Endpoint  | Descripción    |
| ------ | --------- | -------------- |
| GET    | `/`       | Info de la API |
| GET    | `/health` | Health check   |
| GET    | `/docs`   | Swagger UI     |

## 🔐 Autenticación

La API usa JWT (JSON Web Tokens) para autenticación.

### Flujo de autenticación:

1. **Registrar** usuario en `POST /api/v1/auth/register`
2. **Login** en `POST /api/v1/auth/login` → Recibir tokens
3. **Usar** `access_token` en header: `Authorization: Bearer {token}`
4. **Renovar** tokens en `POST /api/v1/auth/refresh` cuando expiren

### Ejemplo con curl:

```bash
# Registrar
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{"email": "test@example.com", "password": "password123", "full_name": "Test User"}'

# Login
curl -X POST http://localhost:8000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email": "test@example.com", "password": "password123"}'

# Obtener perfil (con token)
curl http://localhost:8000/api/v1/users/me \
  -H "Authorization: Bearer {access_token}"
```

## 🛠️ Desarrollo

### Comandos útiles

```bash
# Iniciar servicios
docker-compose up -d

# Ver logs en tiempo real
docker-compose logs -f backend

# Reiniciar backend
docker-compose restart backend

# Detener todo
docker-compose down

# Detener y eliminar volúmenes (¡borra datos!)
docker-compose down -v

# Reconstruir imagen
docker-compose up -d --build
```

### Acceder a la base de datos

```bash
# Con Docker
docker-compose exec db psql -U postgres -d appfirst_db

# O conectar con cliente externo
# Host: localhost
# Port: 5432
# User: postgres
# Password: (ver .env)
# Database: appfirst_db
```

## 📊 Migraciones

Usamos Alembic para migraciones de base de datos.

```bash
# Crear nueva migración
docker-compose exec backend alembic revision --autogenerate -m "descripcion"

# Aplicar migraciones
docker-compose exec backend alembic upgrade head

# Ver historial
docker-compose exec backend alembic history

# Revertir última migración
docker-compose exec backend alembic downgrade -1
```

## 🔧 Variables de Entorno

| Variable                      | Descripción            | Default     |
| ----------------------------- | ---------------------- | ----------- |
| `DB_USER`                     | Usuario PostgreSQL     | postgres    |
| `DB_PASSWORD`                 | Contraseña PostgreSQL  | -           |
| `DB_NAME`                     | Nombre de la BD        | appfirst_db |
| `DB_HOST`                     | Host de la BD          | db          |
| `SECRET_KEY`                  | Clave para JWT         | -           |
| `ACCESS_TOKEN_EXPIRE_MINUTES` | Duración access token  | 30          |
| `REFRESH_TOKEN_EXPIRE_DAYS`   | Duración refresh token | 7           |
| `DEBUG`                       | Modo debug             | True        |

## 📝 Notas

- En producción, cambiar `SECRET_KEY` por una clave segura
- Restringir CORS a dominios específicos
- Usar HTTPS
- Configurar rate limiting

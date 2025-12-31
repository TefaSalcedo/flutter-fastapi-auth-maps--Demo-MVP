# 📡 Guía de la API

Documentación de los endpoints del backend FastAPI.

## Base URL

- **Desarrollo**: `http://localhost:8000`
- **API v1**: `http://localhost:8000/api/v1`

## Documentación Interactiva

- **Swagger UI**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

---

## Autenticación

La API usa JWT (JSON Web Tokens) para autenticación.

### Headers requeridos

```
Authorization: Bearer {access_token}
Content-Type: application/json
```

---

## Endpoints

### Health Check

#### GET /health

Verifica que el servidor esté funcionando.

**Response 200:**

```json
{
  "status": "healthy",
  "service": "AppFirst API"
}
```

---

### Autenticación

#### POST /api/v1/auth/register

Registra un nuevo usuario.

**Request Body:**

```json
{
  "email": "usuario@ejemplo.com",
  "password": "MiContraseña123!",
  "full_name": "Juan Pérez"
}
```

**Response 201:**

```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "email": "usuario@ejemplo.com",
  "full_name": "Juan Pérez",
  "is_active": true,
  "created_at": "2024-01-15T10:30:00Z"
}
```

**Errores:**

- `409 Conflict`: Email ya registrado
- `422 Unprocessable Entity`: Datos inválidos

---

#### POST /api/v1/auth/login

Inicia sesión y obtiene tokens.

**Request Body:**

```json
{
  "email": "usuario@ejemplo.com",
  "password": "MiContraseña123!"
}
```

**Response 200:**

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer"
}
```

**Errores:**

- `401 Unauthorized`: Credenciales incorrectas
- `403 Forbidden`: Usuario inactivo

---

#### POST /api/v1/auth/refresh

Renueva los tokens de acceso.

**Request Body:**

```json
{
  "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

**Response 200:**

```json
{
  "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
  "token_type": "bearer"
}
```

**Errores:**

- `401 Unauthorized`: Token inválido o expirado

---

### Usuarios

#### GET /api/v1/users/me

Obtiene el perfil del usuario autenticado.

**Headers:**

```
Authorization: Bearer {access_token}
```

**Response 200:**

```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "email": "usuario@ejemplo.com",
  "full_name": "Juan Pérez",
  "is_active": true,
  "created_at": "2024-01-15T10:30:00Z"
}
```

**Errores:**

- `401 Unauthorized`: Token inválido o no proporcionado

---

#### PUT /api/v1/users/me

Actualiza el perfil del usuario autenticado.

**Headers:**

```
Authorization: Bearer {access_token}
```

**Request Body:**

```json
{
  "full_name": "Juan Carlos Pérez",
  "password": "NuevaContraseña123!"
}
```

**Response 200:**

```json
{
  "id": "550e8400-e29b-41d4-a716-446655440000",
  "email": "usuario@ejemplo.com",
  "full_name": "Juan Carlos Pérez",
  "is_active": true,
  "created_at": "2024-01-15T10:30:00Z"
}
```

---

## Códigos de Estado

| Código | Significado   | Cuándo ocurre                   |
| ------ | ------------- | ------------------------------- |
| 200    | OK            | Operación exitosa               |
| 201    | Created       | Recurso creado                  |
| 400    | Bad Request   | Datos mal formados              |
| 401    | Unauthorized  | No autenticado o token inválido |
| 403    | Forbidden     | Sin permisos                    |
| 404    | Not Found     | Recurso no existe               |
| 409    | Conflict      | Email ya registrado             |
| 422    | Unprocessable | Error de validación             |
| 500    | Server Error  | Error interno                   |

---

## Ejemplos con cURL

### Registrar usuario

```bash
curl -X POST http://localhost:8000/api/v1/auth/register \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123",
    "full_name": "Test User"
  }'
```

### Login

```bash
curl -X POST http://localhost:8000/api/v1/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "password123"
  }'
```

### Obtener perfil

```bash
curl http://localhost:8000/api/v1/users/me \
  -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

### Refresh token

```bash
curl -X POST http://localhost:8000/api/v1/auth/refresh \
  -H "Content-Type: application/json" \
  -d '{
    "refresh_token": "YOUR_REFRESH_TOKEN"
  }'
```

---

## Validaciones

### Email

- Formato válido de email
- Máximo 255 caracteres
- Único en el sistema

### Password

- Mínimo 8 caracteres
- Máximo 100 caracteres

### Full Name

- Mínimo 2 caracteres
- Máximo 255 caracteres

"""
============================================
Schemas de Usuario - Pydantic
============================================
Define los esquemas de validación para usuarios.

Los schemas de Pydantic se usan para:
- Validar datos de entrada (requests)
- Serializar datos de salida (responses)
- Documentación automática en Swagger
"""

from datetime import datetime
from uuid import UUID

from pydantic import BaseModel, EmailStr, Field, ConfigDict


class UserBase(BaseModel):
    """
    Schema base con campos comunes.
    Otros schemas heredan de este.
    """
    email: EmailStr = Field(
        ...,
        description="Correo electrónico del usuario",
        examples=["usuario@ejemplo.com"]
    )
    full_name: str = Field(
        ...,
        min_length=2,
        max_length=255,
        description="Nombre completo",
        examples=["Juan Pérez"]
    )


class UserCreate(UserBase):
    """
    Schema para crear un nuevo usuario (registro).
    
    Incluye la contraseña en texto plano que será
    hasheada antes de almacenarse.
    """
    password: str = Field(
        ...,
        min_length=8,
        max_length=100,
        description="Contraseña (mínimo 8 caracteres)",
        examples=["MiContraseña123!"]
    )


class UserUpdate(BaseModel):
    """
    Schema para actualizar un usuario.
    Todos los campos son opcionales.
    """
    full_name: str | None = Field(
        None,
        min_length=2,
        max_length=255,
        description="Nuevo nombre completo"
    )
    password: str | None = Field(
        None,
        min_length=8,
        max_length=100,
        description="Nueva contraseña"
    )


class UserResponse(UserBase):
    """
    Schema para respuestas de usuario.
    
    Excluye campos sensibles como la contraseña.
    Se usa en endpoints que devuelven datos de usuario.
    """
    id: UUID = Field(..., description="ID único del usuario")
    is_active: bool = Field(..., description="Si el usuario está activo")
    created_at: datetime = Field(..., description="Fecha de creación")
    
    # Configuración para convertir desde ORM
    model_config = ConfigDict(from_attributes=True)


class UserInDB(UserBase):
    """
    Schema interno que incluye la contraseña hasheada.
    Solo para uso interno, nunca exponer en API.
    """
    id: UUID
    hashed_password: str
    is_active: bool
    is_superuser: bool
    created_at: datetime
    updated_at: datetime
    
    model_config = ConfigDict(from_attributes=True)

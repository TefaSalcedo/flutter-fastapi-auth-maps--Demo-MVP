"""
============================================
Modelo User - SQLAlchemy ORM
============================================
Define la tabla 'users' en la base de datos.
"""

import uuid
from datetime import datetime

from sqlalchemy import String, Boolean, DateTime
from sqlalchemy.dialects.postgresql import UUID
from sqlalchemy.orm import Mapped, mapped_column

from app.db.base import Base


class User(Base):
    """
    Modelo de Usuario para la base de datos.
    
    Representa la tabla 'users' con los campos necesarios
    para autenticación y perfil básico.
    
    Atributos:
        id: Identificador único (UUID)
        email: Correo electrónico (único, indexado)
        hashed_password: Contraseña hasheada con bcrypt
        full_name: Nombre completo del usuario
        is_active: Si el usuario puede iniciar sesión
        is_superuser: Si tiene permisos de administrador
        created_at: Fecha de creación
        updated_at: Fecha de última actualización
    """
    
    __tablename__ = "users"
    
    # ==========================================
    # Columnas de la tabla
    # ==========================================
    
    # ID único usando UUID v4
    # UUID es mejor que autoincrement para:
    # - Seguridad (no predecible)
    # - Sistemas distribuidos
    # - No expone cantidad de usuarios
    id: Mapped[uuid.UUID] = mapped_column(
        UUID(as_uuid=True),
        primary_key=True,
        default=uuid.uuid4
    )
    
    # Email único e indexado para búsquedas rápidas
    email: Mapped[str] = mapped_column(
        String(255),
        unique=True,
        index=True,
        nullable=False
    )
    
    # Contraseña hasheada (nunca almacenar en texto plano)
    hashed_password: Mapped[str] = mapped_column(
        String(255),
        nullable=False
    )
    
    # Nombre completo del usuario
    full_name: Mapped[str] = mapped_column(
        String(255),
        nullable=False
    )
    
    # Estado del usuario
    is_active: Mapped[bool] = mapped_column(
        Boolean,
        default=True,
        nullable=False
    )
    
    # Permisos de superusuario
    is_superuser: Mapped[bool] = mapped_column(
        Boolean,
        default=False,
        nullable=False
    )
    
    # Timestamps automáticos
    created_at: Mapped[datetime] = mapped_column(
        DateTime,
        default=datetime.utcnow,
        nullable=False
    )
    
    updated_at: Mapped[datetime] = mapped_column(
        DateTime,
        default=datetime.utcnow,
        onupdate=datetime.utcnow,
        nullable=False
    )
    
    def __repr__(self) -> str:
        """Representación legible del usuario."""
        return f"<User {self.email}>"

"""
============================================
Seguridad - JWT y Hashing de Contraseñas
============================================
Este módulo maneja toda la lógica de seguridad:
- Hashing de contraseñas con bcrypt
- Generación y validación de tokens JWT
"""

from datetime import datetime, timedelta
from typing import Any

from jose import jwt, JWTError
from passlib.context import CryptContext

from app.core.config import settings


# ============================================
# Configuración de Hashing de Contraseñas
# ============================================
# bcrypt es el algoritmo recomendado para contraseñas
# - Resistente a ataques de fuerza bruta
# - Incluye salt automático
# - Configurable en complejidad
pwd_context = CryptContext(schemes=["bcrypt"], deprecated="auto")


def verify_password(plain_password: str, hashed_password: str) -> bool:
    """
    Verifica si una contraseña coincide con su hash.
    
    Args:
        plain_password: Contraseña en texto plano
        hashed_password: Hash almacenado en la BD
        
    Returns:
        bool: True si coinciden, False si no
    """
    return pwd_context.verify(plain_password, hashed_password)


def get_password_hash(password: str) -> str:
    """
    Genera el hash de una contraseña.
    
    Args:
        password: Contraseña en texto plano
        
    Returns:
        str: Hash de la contraseña para almacenar
    """
    return pwd_context.hash(password)


# ============================================
# Generación de Tokens JWT
# ============================================

def create_access_token(subject: str | Any, expires_delta: timedelta | None = None) -> str:
    """
    Crea un token JWT de acceso.
    
    El token contiene:
    - sub: Identificador del usuario (email o ID)
    - exp: Fecha de expiración
    - type: Tipo de token (access)
    
    Args:
        subject: Identificador del usuario (generalmente el email)
        expires_delta: Tiempo de expiración personalizado
        
    Returns:
        str: Token JWT codificado
    """
    if expires_delta:
        expire = datetime.utcnow() + expires_delta
    else:
        expire = datetime.utcnow() + timedelta(
            minutes=settings.ACCESS_TOKEN_EXPIRE_MINUTES
        )
    
    to_encode = {
        "sub": str(subject),
        "exp": expire,
        "type": "access"
    }
    
    encoded_jwt = jwt.encode(
        to_encode, 
        settings.SECRET_KEY, 
        algorithm=settings.ALGORITHM
    )
    return encoded_jwt


def create_refresh_token(subject: str | Any) -> str:
    """
    Crea un token JWT de refresco.
    
    El refresh token tiene mayor duración y se usa
    para obtener nuevos access tokens sin re-autenticar.
    
    Args:
        subject: Identificador del usuario
        
    Returns:
        str: Token JWT de refresco
    """
    expire = datetime.utcnow() + timedelta(days=settings.REFRESH_TOKEN_EXPIRE_DAYS)
    
    to_encode = {
        "sub": str(subject),
        "exp": expire,
        "type": "refresh"
    }
    
    encoded_jwt = jwt.encode(
        to_encode, 
        settings.SECRET_KEY, 
        algorithm=settings.ALGORITHM
    )
    return encoded_jwt


def decode_token(token: str) -> dict | None:
    """
    Decodifica y valida un token JWT.
    
    Args:
        token: Token JWT a decodificar
        
    Returns:
        dict: Payload del token si es válido
        None: Si el token es inválido o expirado
    """
    try:
        payload = jwt.decode(
            token, 
            settings.SECRET_KEY, 
            algorithms=[settings.ALGORITHM]
        )
        return payload
    except JWTError:
        return None

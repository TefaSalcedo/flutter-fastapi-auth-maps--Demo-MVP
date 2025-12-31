"""
============================================
Dependencies - Inyección de dependencias
============================================
Define las dependencias reutilizables para los endpoints.

FastAPI usa el sistema de Depends() para:
- Inyectar la sesión de BD
- Obtener el usuario autenticado
- Validar permisos
"""

from typing import Annotated

from fastapi import Depends, HTTPException, status
from fastapi.security import OAuth2PasswordBearer
from sqlalchemy.orm import Session

from app.db.session import get_db
from app.models.user import User
from app.services.auth_service import AuthService


# ============================================
# OAuth2 Scheme
# ============================================
# Define cómo se extrae el token del request
# tokenUrl: Endpoint de login para documentación Swagger
oauth2_scheme = OAuth2PasswordBearer(tokenUrl="/api/v1/auth/login")


# ============================================
# Type Aliases para Depends
# ============================================
# Annotated permite definir tipos con metadatos
# Esto hace el código más limpio en los endpoints

# Sesión de base de datos
DBSession = Annotated[Session, Depends(get_db)]

# Token extraído del header Authorization
TokenDep = Annotated[str, Depends(oauth2_scheme)]


def get_current_user(
    db: DBSession,
    token: TokenDep
) -> User:
    """
    Dependency que obtiene el usuario actual del token.
    
    Uso en endpoints:
        @router.get("/me")
        def get_me(current_user: User = Depends(get_current_user)):
            return current_user
    
    Args:
        db: Sesión de BD (inyectada)
        token: Token JWT del header (inyectado)
        
    Returns:
        User: Usuario autenticado
        
    Raises:
        HTTPException 401: Si el token es inválido
    """
    auth_service = AuthService(db)
    return auth_service.get_current_user(token)


def get_current_active_user(
    current_user: Annotated[User, Depends(get_current_user)]
) -> User:
    """
    Dependency que verifica que el usuario esté activo.
    
    Se usa cuando se requiere un usuario activo específicamente.
    
    Args:
        current_user: Usuario del token
        
    Returns:
        User: Usuario activo
        
    Raises:
        HTTPException 403: Si el usuario está inactivo
    """
    if not current_user.is_active:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Inactive user"
        )
    return current_user


# Type alias para usuario actual
CurrentUser = Annotated[User, Depends(get_current_active_user)]

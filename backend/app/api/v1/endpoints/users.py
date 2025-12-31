"""
============================================
Endpoints de Usuarios
============================================
Maneja operaciones del usuario autenticado.

Endpoints:
- GET /me: Obtener perfil actual
- PUT /me: Actualizar perfil
"""

from fastapi import APIRouter

from app.api.deps import DBSession, CurrentUser
from app.schemas.user import UserResponse, UserUpdate
from app.repositories.user_repository import UserRepository


# Crear router con prefijo y tags
router = APIRouter(prefix="/users", tags=["Users"])


@router.get(
    "/me",
    response_model=UserResponse,
    summary="Obtener perfil actual",
    description="""
    Retorna los datos del usuario autenticado.
    
    Requiere token de acceso válido en el header:
    `Authorization: Bearer {access_token}`
    """
)
def get_current_user_profile(
    current_user: CurrentUser
) -> UserResponse:
    """
    Obtiene el perfil del usuario autenticado.
    
    Args:
        current_user: Usuario del token (inyectado por Depends)
        
    Returns:
        UserResponse: Datos del usuario
    """
    return UserResponse.model_validate(current_user)


@router.put(
    "/me",
    response_model=UserResponse,
    summary="Actualizar perfil",
    description="""
    Actualiza los datos del usuario autenticado.
    
    Solo se actualizan los campos proporcionados.
    """
)
def update_current_user(
    user_data: UserUpdate,
    current_user: CurrentUser,
    db: DBSession
) -> UserResponse:
    """
    Actualiza el perfil del usuario autenticado.
    
    Args:
        user_data: Campos a actualizar
        current_user: Usuario del token
        db: Sesión de base de datos
        
    Returns:
        UserResponse: Usuario actualizado
    """
    user_repo = UserRepository(db)
    updated_user = user_repo.update(current_user, user_data)
    return UserResponse.model_validate(updated_user)

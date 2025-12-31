"""
============================================
Endpoints de Autenticación
============================================
Maneja registro, login y refresh de tokens.

Endpoints:
- POST /register: Crear nueva cuenta
- POST /login: Iniciar sesión
- POST /refresh: Renovar tokens
"""

from fastapi import APIRouter, status
from fastapi.security import OAuth2PasswordRequestForm
from typing import Annotated

from app.api.deps import DBSession
from app.schemas.user import UserCreate, UserResponse
from app.schemas.token import Token, RefreshTokenRequest, LoginRequest
from app.services.auth_service import AuthService


# Crear router con prefijo y tags para documentación
router = APIRouter(prefix="/auth", tags=["Authentication"])


@router.post(
    "/register",
    response_model=UserResponse,
    status_code=status.HTTP_201_CREATED,
    summary="Registrar nuevo usuario",
    description="""
    Crea una nueva cuenta de usuario.
    
    - El email debe ser único
    - La contraseña debe tener mínimo 8 caracteres
    - Retorna los datos del usuario creado (sin contraseña)
    """
)
def register(
    user_data: UserCreate,
    db: DBSession
) -> UserResponse:
    """
    Registra un nuevo usuario en el sistema.
    
    Args:
        user_data: Datos del nuevo usuario (email, password, full_name)
        db: Sesión de base de datos
        
    Returns:
        UserResponse: Usuario creado
        
    Raises:
        409 Conflict: Si el email ya está registrado
    """
    auth_service = AuthService(db)
    return auth_service.register(user_data)


@router.post(
    "/login",
    response_model=Token,
    summary="Iniciar sesión",
    description="""
    Autentica un usuario y retorna tokens JWT.
    
    - access_token: Usar en header Authorization: Bearer {token}
    - refresh_token: Usar para obtener nuevos tokens sin re-login
    """
)
def login(
    credentials: LoginRequest,
    db: DBSession
) -> Token:
    """
    Autentica un usuario con email y contraseña.
    
    Args:
        credentials: Email y contraseña
        db: Sesión de base de datos
        
    Returns:
        Token: Access y refresh tokens
        
    Raises:
        401 Unauthorized: Credenciales incorrectas
        403 Forbidden: Usuario inactivo
    """
    auth_service = AuthService(db)
    return auth_service.login(credentials.email, credentials.password)


@router.post(
    "/login/form",
    response_model=Token,
    summary="Login con formulario OAuth2",
    description="Endpoint alternativo compatible con OAuth2PasswordRequestForm para Swagger UI"
)
def login_form(
    form_data: Annotated[OAuth2PasswordRequestForm, ...],
    db: DBSession
) -> Token:
    """
    Login usando formulario OAuth2 (para Swagger UI).
    
    Este endpoint es útil para probar desde la documentación
    interactiva de Swagger.
    """
    auth_service = AuthService(db)
    return auth_service.login(form_data.username, form_data.password)


@router.post(
    "/refresh",
    response_model=Token,
    summary="Renovar tokens",
    description="""
    Obtiene nuevos tokens usando un refresh token válido.
    
    Usar cuando el access_token expire para evitar
    que el usuario tenga que iniciar sesión de nuevo.
    """
)
def refresh_token(
    token_request: RefreshTokenRequest,
    db: DBSession
) -> Token:
    """
    Renueva los tokens de acceso.
    
    Args:
        token_request: Contiene el refresh_token
        db: Sesión de base de datos
        
    Returns:
        Token: Nuevos access y refresh tokens
        
    Raises:
        401 Unauthorized: Refresh token inválido o expirado
    """
    auth_service = AuthService(db)
    return auth_service.refresh_tokens(token_request.refresh_token)

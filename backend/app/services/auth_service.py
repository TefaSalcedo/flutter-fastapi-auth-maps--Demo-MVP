"""
============================================
Servicio de Autenticación
============================================
Contiene la lógica de negocio para autenticación:
- Registro de usuarios
- Login y generación de tokens
- Validación de tokens
- Refresh de tokens
"""

from sqlalchemy.orm import Session

from app.models.user import User
from app.schemas.user import UserCreate, UserResponse
from app.schemas.token import Token
from app.repositories.user_repository import UserRepository
from app.core.security import (
    verify_password,
    create_access_token,
    create_refresh_token,
    decode_token
)
from app.core.exceptions import (
    CredentialsException,
    UserAlreadyExistsException,
    InvalidTokenException,
    InactiveUserException
)


class AuthService:
    """
    Servicio de autenticación.
    
    Orquesta las operaciones de autenticación usando
    el repositorio de usuarios y las funciones de seguridad.
    """
    
    def __init__(self, db: Session):
        """
        Inicializa el servicio con una sesión de BD.
        
        Args:
            db: Sesión de SQLAlchemy
        """
        self.db = db
        self.user_repo = UserRepository(db)
    
    def register(self, user_data: UserCreate) -> UserResponse:
        """
        Registra un nuevo usuario.
        
        Verifica que el email no esté en uso y crea el usuario.
        
        Args:
            user_data: Datos del nuevo usuario
            
        Returns:
            UserResponse: Usuario creado (sin contraseña)
            
        Raises:
            UserAlreadyExistsException: Si el email ya existe
        """
        # Verificar si el email ya está registrado
        if self.user_repo.exists_by_email(user_data.email):
            raise UserAlreadyExistsException()
        
        # Crear usuario
        user = self.user_repo.create(user_data)
        
        return UserResponse.model_validate(user)
    
    def login(self, email: str, password: str) -> Token:
        """
        Autentica un usuario y genera tokens.
        
        Args:
            email: Correo electrónico
            password: Contraseña en texto plano
            
        Returns:
            Token: Access y refresh tokens
            
        Raises:
            CredentialsException: Si las credenciales son inválidas
            InactiveUserException: Si el usuario está desactivado
        """
        # Buscar usuario por email
        user = self.user_repo.get_by_email(email)
        
        if not user:
            raise CredentialsException("Incorrect email or password")
        
        # Verificar contraseña
        if not verify_password(password, user.hashed_password):
            raise CredentialsException("Incorrect email or password")
        
        # Verificar que el usuario esté activo
        if not user.is_active:
            raise InactiveUserException()
        
        # Generar tokens
        access_token = create_access_token(subject=user.email)
        refresh_token = create_refresh_token(subject=user.email)
        
        return Token(
            access_token=access_token,
            refresh_token=refresh_token,
            token_type="bearer"
        )
    
    def refresh_tokens(self, refresh_token: str) -> Token:
        """
        Genera nuevos tokens usando un refresh token válido.
        
        Args:
            refresh_token: Token de refresco
            
        Returns:
            Token: Nuevos access y refresh tokens
            
        Raises:
            InvalidTokenException: Si el token es inválido
        """
        # Decodificar y validar el refresh token
        payload = decode_token(refresh_token)
        
        if not payload:
            raise InvalidTokenException()
        
        # Verificar que sea un refresh token
        if payload.get("type") != "refresh":
            raise InvalidTokenException("Invalid token type")
        
        # Obtener el email del token
        email = payload.get("sub")
        if not email:
            raise InvalidTokenException()
        
        # Verificar que el usuario exista y esté activo
        user = self.user_repo.get_by_email(email)
        if not user:
            raise InvalidTokenException("User not found")
        
        if not user.is_active:
            raise InactiveUserException()
        
        # Generar nuevos tokens
        new_access_token = create_access_token(subject=user.email)
        new_refresh_token = create_refresh_token(subject=user.email)
        
        return Token(
            access_token=new_access_token,
            refresh_token=new_refresh_token,
            token_type="bearer"
        )
    
    def get_current_user(self, token: str) -> User:
        """
        Obtiene el usuario actual desde un access token.
        
        Args:
            token: Access token JWT
            
        Returns:
            User: Usuario autenticado
            
        Raises:
            InvalidTokenException: Si el token es inválido
            InactiveUserException: Si el usuario está desactivado
        """
        # Decodificar token
        payload = decode_token(token)
        
        if not payload:
            raise InvalidTokenException()
        
        # Verificar tipo de token
        if payload.get("type") != "access":
            raise InvalidTokenException("Invalid token type")
        
        # Obtener email
        email = payload.get("sub")
        if not email:
            raise InvalidTokenException()
        
        # Buscar usuario
        user = self.user_repo.get_by_email(email)
        if not user:
            raise InvalidTokenException("User not found")
        
        if not user.is_active:
            raise InactiveUserException()
        
        return user

"""
============================================
Schemas de Token - Pydantic
============================================
Define los esquemas para tokens JWT.
"""

from pydantic import BaseModel, Field


class Token(BaseModel):
    """
    Schema de respuesta de autenticación.
    
    Contiene los tokens necesarios para el cliente:
    - access_token: Para autenticar requests (corta duración)
    - refresh_token: Para obtener nuevos access tokens (larga duración)
    - token_type: Siempre "bearer" para JWT
    """
    access_token: str = Field(
        ...,
        description="Token de acceso JWT"
    )
    refresh_token: str = Field(
        ...,
        description="Token de refresco JWT"
    )
    token_type: str = Field(
        default="bearer",
        description="Tipo de token (siempre 'bearer')"
    )


class TokenPayload(BaseModel):
    """
    Schema del contenido (payload) del token JWT.
    
    Representa los datos decodificados del token.
    """
    sub: str = Field(
        ...,
        description="Subject - identificador del usuario (email)"
    )
    type: str = Field(
        ...,
        description="Tipo de token: 'access' o 'refresh'"
    )


class RefreshTokenRequest(BaseModel):
    """
    Schema para solicitar un nuevo access token.
    """
    refresh_token: str = Field(
        ...,
        description="Token de refresco válido"
    )


class LoginRequest(BaseModel):
    """
    Schema para login de usuario.
    """
    email: str = Field(
        ...,
        description="Correo electrónico",
        examples=["usuario@ejemplo.com"]
    )
    password: str = Field(
        ...,
        description="Contraseña",
        examples=["MiContraseña123!"]
    )

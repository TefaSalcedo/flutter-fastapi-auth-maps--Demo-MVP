"""
============================================
Excepciones Personalizadas
============================================
Define excepciones específicas de la aplicación
para un manejo de errores más granular.
"""

from fastapi import HTTPException, status


class AppException(HTTPException):
    """
    Excepción base de la aplicación.
    Todas las excepciones personalizadas heredan de esta.
    """
    def __init__(
        self, 
        status_code: int, 
        detail: str,
        headers: dict | None = None
    ):
        super().__init__(status_code=status_code, detail=detail, headers=headers)


class CredentialsException(AppException):
    """
    Excepción para credenciales inválidas.
    Se lanza cuando el login falla o el token es inválido.
    """
    def __init__(self, detail: str = "Could not validate credentials"):
        super().__init__(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail=detail,
            headers={"WWW-Authenticate": "Bearer"}
        )


class UserNotFoundException(AppException):
    """
    Excepción cuando un usuario no existe.
    """
    def __init__(self, detail: str = "User not found"):
        super().__init__(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=detail
        )


class UserAlreadyExistsException(AppException):
    """
    Excepción cuando se intenta registrar un email existente.
    """
    def __init__(self, detail: str = "User with this email already exists"):
        super().__init__(
            status_code=status.HTTP_409_CONFLICT,
            detail=detail
        )


class InvalidTokenException(AppException):
    """
    Excepción para tokens inválidos o expirados.
    """
    def __init__(self, detail: str = "Invalid or expired token"):
        super().__init__(
            status_code=status.HTTP_401_UNAUTHORIZED,
            detail=detail,
            headers={"WWW-Authenticate": "Bearer"}
        )


class InactiveUserException(AppException):
    """
    Excepción cuando un usuario está desactivado.
    """
    def __init__(self, detail: str = "Inactive user"):
        super().__init__(
            status_code=status.HTTP_403_FORBIDDEN,
            detail=detail
        )

"""
============================================
Configuración Central - AppFirst Backend
============================================
Este módulo centraliza todas las variables de configuración
usando Pydantic Settings para validación automática.

Pydantic Settings lee automáticamente las variables de entorno
y las valida según los tipos definidos.
"""

from pydantic_settings import BaseSettings
from functools import lru_cache


class Settings(BaseSettings):
    """
    Configuración de la aplicación.
    
    Los valores se cargan automáticamente desde:
    1. Variables de entorno del sistema
    2. Archivo .env en la raíz del proyecto
    
    Atributos:
        PROJECT_NAME: Nombre del proyecto para documentación
        DEBUG: Modo debug (True en desarrollo)
        API_V1_PREFIX: Prefijo para endpoints v1
        
        DATABASE_URL: URL de conexión a PostgreSQL
        
        SECRET_KEY: Clave secreta para firmar JWT
        ALGORITHM: Algoritmo de encriptación JWT
        ACCESS_TOKEN_EXPIRE_MINUTES: Duración del access token
        REFRESH_TOKEN_EXPIRE_DAYS: Duración del refresh token
    """
    
    # Aplicación
    PROJECT_NAME: str = "AppFirst API"
    DEBUG: bool = True
    API_V1_PREFIX: str = "/api/v1"
    
    # Base de datos
    # Se construye desde variables individuales o se usa directamente
    DB_USER: str = "postgres"
    DB_PASSWORD: str = "appfirst_secure_2024"
    DB_HOST: str = "db"
    DB_PORT: str = "5432"
    DB_NAME: str = "appfirst_db"
    DATABASE_URL: str | None = None
    
    # JWT
    SECRET_KEY: str = "dev-secret-key-change-in-production"
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 30
    REFRESH_TOKEN_EXPIRE_DAYS: int = 7
    
    @property
    def database_url(self) -> str:
        """
        Construye la URL de la base de datos.
        Usa DATABASE_URL si está definida, sino la construye.
        """
        if self.DATABASE_URL:
            return self.DATABASE_URL
        return f"postgresql://{self.DB_USER}:{self.DB_PASSWORD}@{self.DB_HOST}:{self.DB_PORT}/{self.DB_NAME}"
    
    class Config:
        # Archivo de variables de entorno
        env_file = ".env"
        # Case insensitive para variables
        case_sensitive = False


@lru_cache()
def get_settings() -> Settings:
    """
    Obtiene la instancia de configuración (singleton).
    
    Usa @lru_cache para crear una única instancia
    y reutilizarla en toda la aplicación.
    
    Returns:
        Settings: Instancia de configuración
    """
    return Settings()


# Instancia global para importar directamente
settings = get_settings()

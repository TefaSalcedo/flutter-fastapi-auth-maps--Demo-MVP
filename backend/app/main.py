"""
============================================
Main - Punto de entrada de la aplicación
============================================
Configura y ejecuta la aplicación FastAPI.

Para ejecutar en desarrollo:
    uvicorn app.main:app --reload

Con Docker:
    docker-compose up
"""

from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.core.config import settings
from app.api.v1.router import api_router
from app.db.base import Base
from app.db.session import engine


# ============================================
# Crear tablas en la base de datos
# ============================================
# En producción, usar migraciones con Alembic
# Esto es solo para desarrollo rápido
def create_tables():
    """Crea las tablas si no existen."""
    Base.metadata.create_all(bind=engine)


# ============================================
# Crear aplicación FastAPI
# ============================================
app = FastAPI(
    title=settings.PROJECT_NAME,
    description="""
    ## AppFirst API
    
    Backend para la aplicación móvil AppFirst.
    
    ### Funcionalidades:
    - **Autenticación**: Registro, login y manejo de sesión con JWT
    - **Usuarios**: Gestión de perfiles de usuario
    
    ### Autenticación:
    1. Registrar usuario en `/api/v1/auth/register`
    2. Iniciar sesión en `/api/v1/auth/login`
    3. Usar el `access_token` en el header: `Authorization: Bearer {token}`
    4. Renovar tokens en `/api/v1/auth/refresh` cuando expiren
    """,
    version="1.0.0",
    openapi_url=f"{settings.API_V1_PREFIX}/openapi.json",
    docs_url="/docs",  # Swagger UI
    redoc_url="/redoc"  # ReDoc
)


# ============================================
# Configurar CORS
# ============================================
# CORS permite que el frontend (Flutter) se comunique con el backend
# En producción, restringir origins a dominios específicos
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # En producción: ["https://tudominio.com"]
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


# ============================================
# Incluir routers
# ============================================
app.include_router(api_router, prefix=settings.API_V1_PREFIX)


# ============================================
# Eventos de ciclo de vida
# ============================================
@app.on_event("startup")
async def startup_event():
    """
    Se ejecuta al iniciar la aplicación.
    Crea las tablas de la base de datos.
    """
    create_tables()
    print(f"🚀 {settings.PROJECT_NAME} iniciado")
    print(f"📚 Documentación: http://localhost:8000/docs")


@app.on_event("shutdown")
async def shutdown_event():
    """Se ejecuta al detener la aplicación."""
    print(f"👋 {settings.PROJECT_NAME} detenido")


# ============================================
# Endpoint de salud
# ============================================
@app.get(
    "/health",
    tags=["Health"],
    summary="Verificar estado del servidor"
)
def health_check():
    """
    Endpoint para verificar que el servidor está funcionando.
    Útil para health checks de Docker/Kubernetes.
    """
    return {
        "status": "healthy",
        "service": settings.PROJECT_NAME
    }


@app.get(
    "/",
    tags=["Root"],
    summary="Información de la API"
)
def root():
    """Endpoint raíz con información básica."""
    return {
        "message": f"Bienvenido a {settings.PROJECT_NAME}",
        "docs": "/docs",
        "version": "1.0.0"
    }

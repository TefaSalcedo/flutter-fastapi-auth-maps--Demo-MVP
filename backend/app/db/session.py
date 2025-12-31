"""
============================================
Sesión de Base de Datos
============================================
Configura la conexión y sesión de SQLAlchemy.
"""

from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker, Session
from typing import Generator

from app.core.config import settings


# ============================================
# Motor de Base de Datos
# ============================================
# El engine es el punto de conexión a la BD
# pool_pre_ping: Verifica conexiones antes de usarlas
engine = create_engine(
    settings.database_url,
    pool_pre_ping=True,
    echo=settings.DEBUG  # Muestra SQL en consola si DEBUG=True
)

# ============================================
# Fábrica de Sesiones
# ============================================
# SessionLocal crea nuevas sesiones de BD
# autocommit=False: Requiere commit explícito
# autoflush=False: No hace flush automático
SessionLocal = sessionmaker(
    autocommit=False,
    autoflush=False,
    bind=engine
)


def get_db() -> Generator[Session, None, None]:
    """
    Dependency que provee una sesión de BD.
    
    Uso en endpoints:
        @router.get("/users")
        def get_users(db: Session = Depends(get_db)):
            ...
    
    La sesión se cierra automáticamente al terminar el request,
    incluso si ocurre una excepción.
    
    Yields:
        Session: Sesión de SQLAlchemy
    """
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

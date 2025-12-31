"""
============================================
Base Declarativa SQLAlchemy
============================================
Define la clase base para todos los modelos ORM.
"""

from sqlalchemy.orm import DeclarativeBase


class Base(DeclarativeBase):
    """
    Clase base para todos los modelos SQLAlchemy.
    
    Todos los modelos de la aplicación deben heredar de esta clase.
    SQLAlchemy usa esta base para:
    - Registrar todos los modelos
    - Generar el esquema de la BD
    - Crear las migraciones con Alembic
    """
    pass

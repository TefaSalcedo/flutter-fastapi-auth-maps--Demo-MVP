"""
============================================
Router Principal v1
============================================
Agrupa todos los endpoints de la versión 1 de la API.
"""

from fastapi import APIRouter

from app.api.v1.endpoints import auth, users


# Router principal de v1
api_router = APIRouter()

# Incluir routers de cada módulo
api_router.include_router(auth.router)
api_router.include_router(users.router)

"""
============================================
Repositorio de Usuarios
============================================
Encapsula todas las operaciones de base de datos
relacionadas con usuarios.

El patrón Repository separa la lógica de acceso a datos
de la lógica de negocio, facilitando:
- Testing (se puede mockear fácilmente)
- Cambio de base de datos sin afectar servicios
- Código más limpio y mantenible
"""

from uuid import UUID
from typing import Optional

from sqlalchemy.orm import Session
from sqlalchemy import select

from app.models.user import User
from app.schemas.user import UserCreate, UserUpdate
from app.core.security import get_password_hash


class UserRepository:
    """
    Repositorio para operaciones CRUD de usuarios.
    
    Cada método recibe una sesión de BD como parámetro,
    permitiendo control de transacciones desde el servicio.
    """
    
    def __init__(self, db: Session):
        """
        Inicializa el repositorio con una sesión de BD.
        
        Args:
            db: Sesión de SQLAlchemy
        """
        self.db = db
    
    def get_by_id(self, user_id: UUID) -> Optional[User]:
        """
        Obtiene un usuario por su ID.
        
        Args:
            user_id: UUID del usuario
            
        Returns:
            User si existe, None si no
        """
        return self.db.get(User, user_id)
    
    def get_by_email(self, email: str) -> Optional[User]:
        """
        Obtiene un usuario por su email.
        
        Args:
            email: Correo electrónico
            
        Returns:
            User si existe, None si no
        """
        statement = select(User).where(User.email == email)
        return self.db.execute(statement).scalar_one_or_none()
    
    def create(self, user_data: UserCreate) -> User:
        """
        Crea un nuevo usuario en la base de datos.
        
        La contraseña se hashea antes de almacenarse.
        
        Args:
            user_data: Datos del nuevo usuario
            
        Returns:
            User: Usuario creado con ID asignado
        """
        # Crear instancia del modelo con contraseña hasheada
        db_user = User(
            email=user_data.email,
            full_name=user_data.full_name,
            hashed_password=get_password_hash(user_data.password)
        )
        
        # Agregar a la sesión y persistir
        self.db.add(db_user)
        self.db.commit()
        self.db.refresh(db_user)  # Recargar para obtener valores generados
        
        return db_user
    
    def update(self, user: User, user_data: UserUpdate) -> User:
        """
        Actualiza un usuario existente.
        
        Solo actualiza los campos proporcionados (no None).
        
        Args:
            user: Usuario a actualizar
            user_data: Nuevos datos
            
        Returns:
            User: Usuario actualizado
        """
        update_data = user_data.model_dump(exclude_unset=True)
        
        # Si se actualiza la contraseña, hashearla
        if "password" in update_data:
            update_data["hashed_password"] = get_password_hash(
                update_data.pop("password")
            )
        
        # Actualizar campos
        for field, value in update_data.items():
            setattr(user, field, value)
        
        self.db.commit()
        self.db.refresh(user)
        
        return user
    
    def delete(self, user: User) -> None:
        """
        Elimina un usuario de la base de datos.
        
        Args:
            user: Usuario a eliminar
        """
        self.db.delete(user)
        self.db.commit()
    
    def exists_by_email(self, email: str) -> bool:
        """
        Verifica si existe un usuario con el email dado.
        
        Args:
            email: Correo a verificar
            
        Returns:
            bool: True si existe, False si no
        """
        statement = select(User.id).where(User.email == email)
        result = self.db.execute(statement).scalar_one_or_none()
        return result is not None

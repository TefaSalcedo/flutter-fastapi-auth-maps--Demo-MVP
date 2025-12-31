/// ============================================
/// Location Repository - Contrato del repositorio
/// ============================================
/// Define las operaciones de ubicación disponibles.

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/location_entity.dart';

abstract class LocationRepository {
  /// Obtiene la ubicación actual del dispositivo
  Future<Either<Failure, LocationEntity>> getCurrentLocation();
  
  /// Verifica si los servicios de ubicación están habilitados
  Future<bool> isLocationServiceEnabled();
  
  /// Verifica si tiene permiso de ubicación
  Future<bool> hasLocationPermission();
  
  /// Solicita permiso de ubicación
  Future<bool> requestLocationPermission();
}

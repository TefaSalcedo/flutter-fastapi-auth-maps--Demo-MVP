/// ============================================
/// Get Current Location - Caso de uso
/// ============================================
/// Obtiene la ubicación actual del dispositivo.

import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../entities/location_entity.dart';
import '../repositories/location_repository.dart';

class GetCurrentLocation {
  final LocationRepository _repository;
  
  GetCurrentLocation(this._repository);
  
  /// Ejecuta el caso de uso
  /// 
  /// Retorna [LocationEntity] si es exitoso, [Failure] si hay error
  Future<Either<Failure, LocationEntity>> call() async {
    return await _repository.getCurrentLocation();
  }
}

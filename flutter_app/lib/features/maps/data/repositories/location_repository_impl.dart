/// ============================================
/// Location Repository Implementation
/// ============================================
/// Implementa el contrato LocationRepository.

import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/repositories/location_repository.dart';
import '../datasources/location_datasource.dart';

class LocationRepositoryImpl implements LocationRepository {
  final LocationDataSource _locationDataSource;
  
  LocationRepositoryImpl({required LocationDataSource locationDataSource})
      : _locationDataSource = locationDataSource;
  
  @override
  Future<Either<Failure, LocationEntity>> getCurrentLocation() async {
    try {
      final location = await _locationDataSource.getCurrentLocation();
      return Right(location);
    } on AppException catch (e) {
      return Left(LocationFailure(e.message));
    } catch (e) {
      return Left(LocationFailure(e.toString()));
    }
  }
  
  @override
  Future<bool> isLocationServiceEnabled() async {
    return await _locationDataSource.isLocationServiceEnabled();
  }
  
  @override
  Future<bool> hasLocationPermission() async {
    final permission = await _locationDataSource.checkPermission();
    return permission == LocationPermission.always ||
           permission == LocationPermission.whileInUse;
  }
  
  @override
  Future<bool> requestLocationPermission() async {
    final permission = await _locationDataSource.requestPermission();
    return permission == LocationPermission.always ||
           permission == LocationPermission.whileInUse;
  }
}

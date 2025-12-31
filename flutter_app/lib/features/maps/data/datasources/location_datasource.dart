/// ============================================
/// Location DataSource - Fuente de datos de ubicación
/// ============================================
/// Maneja la obtención de ubicación del dispositivo.

import 'package:geolocator/geolocator.dart';

import '../../../../core/errors/exceptions.dart';
import '../models/location_model.dart';

/// Contrato del datasource de ubicación
abstract class LocationDataSource {
  /// Obtiene la ubicación actual
  Future<LocationModel> getCurrentLocation();
  
  /// Verifica si los servicios de ubicación están habilitados
  Future<bool> isLocationServiceEnabled();
  
  /// Verifica el estado del permiso de ubicación
  Future<LocationPermission> checkPermission();
  
  /// Solicita permiso de ubicación
  Future<LocationPermission> requestPermission();
}

/// Implementación usando Geolocator
class LocationDataSourceImpl implements LocationDataSource {
  @override
  Future<LocationModel> getCurrentLocation() async {
    try {
      // Verificar si el servicio está habilitado
      final serviceEnabled = await isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw const AppException(
          message: 'Los servicios de ubicación están deshabilitados',
        );
      }
      
      // Verificar permisos
      var permission = await checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await requestPermission();
        if (permission == LocationPermission.denied) {
          throw const AppException(
            message: 'Permiso de ubicación denegado',
          );
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        throw const AppException(
          message: 'Permiso de ubicación denegado permanentemente. '
              'Habilítalo desde la configuración del dispositivo.',
        );
      }
      
      // Obtener ubicación
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      return LocationModel(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
        altitude: position.altitude,
        timestamp: position.timestamp,
      );
    } catch (e) {
      if (e is AppException) rethrow;
      throw AppException(message: 'Error al obtener ubicación: $e');
    }
  }
  
  @override
  Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }
  
  @override
  Future<LocationPermission> checkPermission() async {
    return await Geolocator.checkPermission();
  }
  
  @override
  Future<LocationPermission> requestPermission() async {
    return await Geolocator.requestPermission();
  }
}

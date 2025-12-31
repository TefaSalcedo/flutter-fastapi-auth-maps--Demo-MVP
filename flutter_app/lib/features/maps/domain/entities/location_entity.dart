/// ============================================
/// Location Entity - Entidad de ubicación
/// ============================================
/// Representa una ubicación geográfica.

import 'package:equatable/equatable.dart';

class LocationEntity extends Equatable {
  /// Latitud
  final double latitude;
  
  /// Longitud
  final double longitude;
  
  /// Precisión en metros (opcional)
  final double? accuracy;
  
  /// Altitud en metros (opcional)
  final double? altitude;
  
  /// Timestamp de la ubicación
  final DateTime? timestamp;

  const LocationEntity({
    required this.latitude,
    required this.longitude,
    this.accuracy,
    this.altitude,
    this.timestamp,
  });

  @override
  List<Object?> get props => [latitude, longitude, accuracy, altitude, timestamp];
  
  @override
  String toString() => 'LocationEntity(lat: $latitude, lng: $longitude)';
}

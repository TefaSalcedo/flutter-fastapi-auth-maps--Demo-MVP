/// ============================================
/// Map Events - Eventos del mapa
/// ============================================
/// Define los eventos que el MapBloc puede recibir.

part of 'map_bloc.dart';

/// Clase base para eventos del mapa
abstract class MapEvent extends Equatable {
  const MapEvent();
  
  @override
  List<Object?> get props => [];
}

/// Evento: Solicitar ubicación actual
class MapLocationRequested extends MapEvent {}

/// Evento: Mover cámara a una ubicación
class MapCameraMoved extends MapEvent {
  final double latitude;
  final double longitude;
  final double? zoom;
  
  const MapCameraMoved({
    required this.latitude,
    required this.longitude,
    this.zoom,
  });
  
  @override
  List<Object?> get props => [latitude, longitude, zoom];
}

/// Evento: Agregar marcador
class MapMarkerAdded extends MapEvent {
  final String id;
  final double latitude;
  final double longitude;
  final String? title;
  
  const MapMarkerAdded({
    required this.id,
    required this.latitude,
    required this.longitude,
    this.title,
  });
  
  @override
  List<Object?> get props => [id, latitude, longitude, title];
}

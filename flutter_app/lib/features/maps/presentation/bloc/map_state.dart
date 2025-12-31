/// ============================================
/// Map States - Estados del mapa
/// ============================================
/// Define los posibles estados del MapBloc.

part of 'map_bloc.dart';

/// Clase base para estados del mapa
abstract class MapState extends Equatable {
  const MapState();
  
  @override
  List<Object?> get props => [];
}

/// Estado inicial
class MapInitial extends MapState {}

/// Estado de carga
class MapLoading extends MapState {}

/// Estado con ubicación obtenida
class MapLocationLoaded extends MapState {
  final LocationEntity location;
  
  const MapLocationLoaded(this.location);
  
  @override
  List<Object?> get props => [location];
}

/// Estado de error
class MapError extends MapState {
  final String message;
  
  const MapError(this.message);
  
  @override
  List<Object?> get props => [message];
}

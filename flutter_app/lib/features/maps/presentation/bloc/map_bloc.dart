/// ============================================
/// Map BLoC - Business Logic Component
/// ============================================
/// Maneja la lógica del mapa y ubicación.

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/location_entity.dart';
import '../../domain/usecases/get_current_location.dart';

part 'map_event.dart';
part 'map_state.dart';

class MapBloc extends Bloc<MapEvent, MapState> {
  final GetCurrentLocation _getCurrentLocation;
  
  MapBloc({
    required GetCurrentLocation getCurrentLocation,
  })  : _getCurrentLocation = getCurrentLocation,
        super(MapInitial()) {
    on<MapLocationRequested>(_onLocationRequested);
    on<MapCameraMoved>(_onCameraMoved);
  }
  
  /// Handler: Solicitar ubicación actual
  Future<void> _onLocationRequested(
    MapLocationRequested event,
    Emitter<MapState> emit,
  ) async {
    emit(MapLoading());
    
    final result = await _getCurrentLocation();
    
    result.fold(
      (failure) => emit(MapError(failure.message)),
      (location) => emit(MapLocationLoaded(location)),
    );
  }
  
  /// Handler: Mover cámara
  Future<void> _onCameraMoved(
    MapCameraMoved event,
    Emitter<MapState> emit,
  ) async {
    // Crear una ubicación desde las coordenadas
    final location = LocationEntity(
      latitude: event.latitude,
      longitude: event.longitude,
    );
    emit(MapLocationLoaded(location));
  }
}

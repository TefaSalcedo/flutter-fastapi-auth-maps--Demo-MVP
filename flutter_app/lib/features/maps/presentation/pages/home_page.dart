/// ============================================
/// Home Page - Pantalla principal con mapa
/// ============================================
/// Muestra el mapa de Google Maps con la ubicación del usuario.

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/router/app_router.dart';
import '../../../../injection_container.dart' as di;
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/map_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<MapBloc>()..add(MapLocationRequested()),
      child: const _HomePageContent(),
    );
  }
}

class _HomePageContent extends StatefulWidget {
  const _HomePageContent();

  @override
  State<_HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<_HomePageContent> {
  GoogleMapController? _mapController;
  
  // Ubicación por defecto (Bogotá, Colombia)
  static const _defaultLocation = LatLng(4.7110, -74.0721);
  static const _defaultZoom = 14.0;

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  void _onMapCreated(GoogleMapController controller) {
    _mapController = controller;
  }

  void _centerOnLocation(double lat, double lng) {
    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(LatLng(lat, lng), _defaultZoom),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Cerrar sesión'),
        content: const Text('¿Estás seguro de que quieres cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<AuthBloc>().add(AuthLogoutRequested());
            },
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go(AppRouter.login);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('AppFirst'),
          actions: [
            // Botón de ubicación
            IconButton(
              icon: const Icon(Icons.my_location),
              onPressed: () {
                context.read<MapBloc>().add(MapLocationRequested());
              },
              tooltip: 'Mi ubicación',
            ),
            // Menú de opciones
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'logout') {
                  _showLogoutDialog();
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'profile',
                  child: ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text('Perfil'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const PopupMenuItem(
                  value: 'logout',
                  child: ListTile(
                    leading: Icon(Icons.logout),
                    title: Text('Cerrar sesión'),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          ],
        ),
        body: BlocConsumer<MapBloc, MapState>(
          listener: (context, state) {
            if (state is MapLocationLoaded) {
              _centerOnLocation(
                state.location.latitude,
                state.location.longitude,
              );
            } else if (state is MapError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.orange,
                  action: SnackBarAction(
                    label: 'Reintentar',
                    textColor: Colors.white,
                    onPressed: () {
                      context.read<MapBloc>().add(MapLocationRequested());
                    },
                  ),
                ),
              );
            }
          },
          builder: (context, state) {
            // Determinar ubicación inicial y marcadores
            LatLng initialPosition = _defaultLocation;
            Set<Marker> markers = {};
            
            if (state is MapLocationLoaded) {
              initialPosition = LatLng(
                state.location.latitude,
                state.location.longitude,
              );
              markers = {
                Marker(
                  markerId: const MarkerId('current_location'),
                  position: initialPosition,
                  infoWindow: const InfoWindow(title: 'Mi ubicación'),
                  icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueAzure,
                  ),
                ),
              };
            }
            
            return Stack(
              children: [
                // Mapa de Google
                GoogleMap(
                  onMapCreated: _onMapCreated,
                  initialCameraPosition: CameraPosition(
                    target: initialPosition,
                    zoom: _defaultZoom,
                  ),
                  markers: markers,
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                  zoomControlsEnabled: false,
                  mapToolbarEnabled: false,
                ),
                
                // Indicador de carga
                if (state is MapLoading)
                  Container(
                    color: Colors.black26,
                    child: const Center(
                      child: Card(
                        child: Padding(
                          padding: EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 16),
                              Text('Obteniendo ubicación...'),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        
        // FAB para centrar en ubicación
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            context.read<MapBloc>().add(MapLocationRequested());
          },
          child: const Icon(Icons.gps_fixed),
        ),
      ),
    );
  }
}

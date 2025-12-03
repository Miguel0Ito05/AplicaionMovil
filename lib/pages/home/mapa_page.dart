// VISUAL PARA USUARIOS – SOLO CONSULTA

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapaPage extends StatefulWidget {
  const MapaPage({super.key});

  @override
  State<MapaPage> createState() => _MapaPageState();
}

class _MapaPageState extends State<MapaPage> {
  late GoogleMapController _controller;
  Set<Polyline> _polylines = {}; // Para dibujar rutas en el mapa

  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(3.8801, -77.0311), // Buenaventura
    zoom: 14,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi Mapa Tura"),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.pushNamed(context, '/inicio');
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: _initialPosition,
            onMapCreated: (controller) {
              _controller = controller;
            },
            zoomControlsEnabled: true,
            markers: {
              const Marker(
                markerId: MarkerId("buenaventura"),
                position: LatLng(3.8801, -77.0311),
                infoWindow: InfoWindow(title: "Buenaventura"),
              ),
            },
            polylines: _polylines,
          ),

          // 🔹 Botón flotante SOLO PARA CONSULTAR rutas
          Positioned(
            bottom: 20,
            left: 20,
            child: FloatingActionButton.extended(
              onPressed: () async {
                // Abre la lista de rutas SOLO PARA VERLAS
                final rutaCompleta = await Navigator.pushNamed(
                  context,
                  '/rutasUsuario', // <-- ruta especial SOLO CONSULTA
                );

                // Si el usuario selecciona una ruta, dibujarla
                if (rutaCompleta != null) {
                  _mostrarRutaEnMapa(rutaCompleta as Map<String, dynamic>);
                }
              },
              label: const Text('Ver rutas'),
              icon: const Icon(Icons.map),
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Dibuja la ruta seleccionada en el mapa
  void _mostrarRutaEnMapa(Map<String, dynamic> ruta) {
    try {
      final shape = ruta["shape"];
      final coords = shape["coordinates"];

      final points = coords
          .map<LatLng>((c) => LatLng(c[1], c[0])) // [lng, lat]
          .toList();

      final polyline = Polyline(
        polylineId: const PolylineId('rutaSeleccionada'),
        color: Colors.blue,
        width: 5,
        points: points,
      );

      setState(() {
        _polylines = {polyline};
      });

      if (points.isNotEmpty) {
        _controller.animateCamera(CameraUpdate.newLatLngZoom(points.first, 14));
      }
    } catch (e) {
      print("❌ Error al mostrar la ruta: $e");
    }
  }
}

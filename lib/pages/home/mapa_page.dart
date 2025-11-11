import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:aplicacionmovil/pages/rutas/rutas_list_page.dart';

class MapaPage extends StatefulWidget {
  const MapaPage({super.key});

  @override
  State<MapaPage> createState() => _MapaPageState();
}

class _MapaPageState extends State<MapaPage> {
  late GoogleMapController _controller;
  Set<Polyline> _polylines = {}; // 👈 para dibujar rutas

  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(3.8801, -77.0311), // Buenaventura
    zoom: 14,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mi Mapa Tura"),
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

          // 👇 botón flotante encima del mapa
          Positioned(
            bottom: 20,
            left: 20,
            child: FloatingActionButton.extended(
              onPressed: () async {
                final coordenadasSeleccionadas = await Navigator.pushNamed(
                  context,
                  '/rutas',
                );
                if (coordenadasSeleccionadas != null) {
                  _mostrarRutaEnMapa(coordenadasSeleccionadas as List);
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

  // 👇 Dibuja la ruta en el mapa
  void _mostrarRutaEnMapa(List coordenadas) {
    final points = coordenadas.map((p) => LatLng(p['lat'], p['lng'])).toList();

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
      _controller.animateCamera(CameraUpdate.newLatLng(points.first));
    }
  }
}
//Vista ADMIN

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../api/api_service.dart';

class MapaConRutasPage extends StatefulWidget {
  const MapaConRutasPage({super.key});

  @override
  State<MapaConRutasPage> createState() => _MapaConRutasPageState();
}

class _MapaConRutasPageState extends State<MapaConRutasPage> {
  GoogleMapController? _controller;
  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  List<dynamic> rutas = [];
  bool cargando = true;

  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(3.8801, -77.0311), // Buenaventura
    zoom: 13,
  );

  @override
  void initState() {
    super.initState();
    _cargarRutas();
  }

  Future<void> _cargarRutas() async {
    final data = await ApiService.obtenerRutas();
    setState(() {
      rutas = data;
      cargando = false;
    });
  }

  // 🔹 Dibuja una ruta seleccionada en el mapa
  void _mostrarRutaEnMapa(Map<String, dynamic> ruta) {
    try {
      final shapeRaw = ruta['shape'];
      final shape = shapeRaw is String ? jsonDecode(shapeRaw) : shapeRaw;
      List<List<dynamic>> coordSets = [];

      if (shape["type"] == "LineString") {
        coordSets = [shape["coordinates"]];
      } else if (shape["type"] == "MultiLineString") {
        coordSets = List<List<dynamic>>.from(shape["coordinates"]);
      }

      final puntos = coordSets
          .expand((segmento) => segmento.map((c) => LatLng(c[1], c[0])))
          .toList();

      if (puntos.isEmpty) return;

      setState(() {
        _polylines = {
          Polyline(
            polylineId: PolylineId(ruta['id'] ?? 'ruta'),
            color: Colors.green,
            width: 5,
            points: puntos,
          ),
        };
        _markers = {
          Marker(
            markerId: const MarkerId('inicio'),
            position: puntos.first,
            infoWindow: const InfoWindow(title: 'Inicio'),
          ),
          Marker(
            markerId: const MarkerId('fin'),
            position: puntos.last,
            infoWindow: const InfoWindow(title: 'Fin'),
          ),
        };
      });

      _controller?.animateCamera(CameraUpdate.newLatLngZoom(puntos.first, 14));
    } catch (e) {
      print("🚨 Error al mostrar ruta: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("MapaTura"),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            tooltip: "Ver todas las rutas",
            onPressed: () {
              Navigator.pushNamed(context, '/rutas');
            },
          ),

          IconButton(
            icon: const Icon(Icons.directions_bus),
            tooltip: "Crear vehículo",
            onPressed: () {
              Navigator.pushNamed(context, '/registrovehiculo');
            },
          ),
        ],
      ),

      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // 🗺️ Mapa arriba
                Expanded(
                  flex: 2,
                  child: GoogleMap(
                    initialCameraPosition: _initialPosition,
                    onMapCreated: (controller) => _controller = controller,
                    polylines: _polylines,
                    markers: _markers,
                    zoomControlsEnabled: true,
                  ),
                ),

                // 📋 Lista de rutas abajo
                Expanded(
                  flex: 1,
                  child: Container(
                    width: double.infinity,
                    color: Colors.grey[100],
                    child: rutas.isEmpty
                        ? const Center(
                            child: Text("No hay rutas registradas aún."),
                          )
                        : ListView.builder(
                            itemCount: rutas.length,
                            itemBuilder: (context, index) {
                              final ruta = rutas[index];
                              return ListTile(
                                leading: const Icon(
                                  Icons.route,
                                  color: Colors.green,
                                ),
                                title: Text(
                                  ruta['nombre_ruta'] ?? 'Ruta sin nombre',
                                ),
                                subtitle: Text(
                                  "Creada el: ${ruta['created_at'] ?? '-'}",
                                  style: const TextStyle(fontSize: 12),
                                ),
                                onTap: () => _mostrarRutaEnMapa(ruta),
                              );
                            },
                          ),
                  ),
                ),
              ],
            ),
    );
  }
}

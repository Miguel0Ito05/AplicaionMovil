import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapaRutaPage extends StatefulWidget {
  const MapaRutaPage({super.key});

  @override
  State<MapaRutaPage> createState() => _MapaRutaPageState();
}

class _MapaRutaPageState extends State<MapaRutaPage> {
  GoogleMapController? _mapController;
  Set<Polyline> _polylines = {};
  Set<Marker> _markers = {};
  LatLng? _puntoInicial;
  String _nombreRuta = "Ruta";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final ruta =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    _nombreRuta = ruta['nombre_ruta'] ?? "Ruta sin nombre";

    try {
      final shapeRaw = ruta['shape'];

      if (shapeRaw == null) {
        print("⚠️ La ruta no tiene campo 'shape'");
        return;
      }

      // 🔹 Decodificar si viene como String
      final shape = shapeRaw is String ? jsonDecode(shapeRaw) : shapeRaw;
      print("🗺️ GeoJSON procesado: $shape");

      List<List<dynamic>> coordSets = [];

      if (shape["type"] == "LineString") {
        coordSets = [shape["coordinates"]];
      } else if (shape["type"] == "MultiLineString") {
        coordSets = List<List<dynamic>>.from(shape["coordinates"]);
      } else {
        print("⚠️ Tipo de GeoJSON desconocido: ${shape['type']}");
        return;
      }

      // 🔹 Convertir todos los segmentos en una sola lista de LatLng
      final puntos = coordSets
          .expand((segmento) => segmento.map((c) => LatLng(c[1], c[0])))
          .toList();

      if (puntos.isNotEmpty) {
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
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueGreen,
              ),
            ),
            Marker(
              markerId: const MarkerId('fin'),
              position: puntos.last,
              infoWindow: const InfoWindow(title: 'Fin'),
              icon: BitmapDescriptor.defaultMarkerWithHue(
                BitmapDescriptor.hueRed,
              ),
            ),
          };
          _puntoInicial = puntos.first;
        });

        // Centrar el mapa en el inicio
        _mapController?.animateCamera(CameraUpdate.newLatLngZoom(puntos.first, 15));

      }
    } catch (e) {
      print("🚨 Error al procesar GeoJSON: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_nombreRuta),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
      ),
      body: _puntoInicial == null
          ? const Center(child: Text("No hay datos de coordenadas"))
          : GoogleMap(
              initialCameraPosition: CameraPosition(
                target: _puntoInicial!,
                zoom: 15,
              ),
              polylines: _polylines,
              markers: _markers,
              onMapCreated: (controller) {
                _mapController = controller;
              },
            ),
    );
  }
}

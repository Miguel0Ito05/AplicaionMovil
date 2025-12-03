import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapaRutaPage1 extends StatefulWidget {
  final Map<String, dynamic> ruta;

  const MapaRutaPage1({super.key, required this.ruta});

  @override
  State<MapaRutaPage1> createState() => _MapaRutaPageState();
}

class _MapaRutaPageState extends State<MapaRutaPage1> {
  GoogleMapController? _controller;
  Set<Marker> _markers = {};
  Set<Polyline> _polylines = {};

  @override
  void initState() {
    super.initState();
    _mostrarRutaEnMapa(widget.ruta);
  }

  // 🔹 Dibuja la ruta según el "shape"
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

      _polylines = {
        Polyline(
          polylineId: PolylineId(ruta['id'].toString()),
          color: Colors.green,
          width: 5,
          points: puntos,
        ),
      };

      setState(() {});

      _controller?.animateCamera(CameraUpdate.newLatLngZoom(puntos.first, 14));
    } catch (e) {
      print("🚨 Error al mostrar ruta: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
        title: const Text("Mi Mapa Tura"),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),
        ],
      ),

      body: GoogleMap(
        initialCameraPosition: const CameraPosition(
          target: LatLng(4.65, -74.05),
          zoom: 12,
        ),
        myLocationEnabled: false,
        zoomControlsEnabled: true,
        markers: _markers,
        polylines: _polylines,
        onMapCreated: (controller) {
          _controller = controller;
          Future.delayed(const Duration(milliseconds: 400), () {
            _mostrarRutaEnMapa(widget.ruta);
          });
        },
      ),
    );
  }
}

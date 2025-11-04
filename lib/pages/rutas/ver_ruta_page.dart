import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:aplicacionmovil/pages/api/api_service.dart';

class VerRutaPage extends StatefulWidget {
  final String rutaId;
  const VerRutaPage({super.key, required this.rutaId});

  @override
  State<VerRutaPage> createState() => _VerRutaPageState();
}

class _VerRutaPageState extends State<VerRutaPage> {
  Map<String, dynamic>? rutaDetalle;
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarRuta();
  }

  Future<void> cargarRuta() async {
    final data = await ApiService.obtenerRutaDetalle(widget.rutaId);
    setState(() {
      rutaDetalle = data;
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (cargando) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (rutaDetalle == null || rutaDetalle!['shape'] == null) {
      return const Scaffold(
        body: Center(child: Text("No se pudo cargar la ruta")),
      );
    }

    final coords = (rutaDetalle!['shape']['coordinates'] as List)
        .map((c) => LatLng(c[1], c[0]))
        .toList();

    return Scaffold(
      appBar: AppBar(title: Text(rutaDetalle!['nombre_ruta'] ?? "Ruta")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: coords.first,
          zoom: 14,
        ),
        polylines: {
          Polyline(
            polylineId: const PolylineId("ruta"),
            color: Colors.blue,
            width: 5,
            points: coords,
          ),
        },
        markers: {
          Marker(
            markerId: const MarkerId("inicio"),
            position: coords.first,
            infoWindow: const InfoWindow(title: "Inicio"),
          ),
          Marker(
            markerId: const MarkerId("fin"),
            position: coords.last,
            infoWindow: const InfoWindow(title: "Fin"),
          ),
        },
      ),
    );
  }
}

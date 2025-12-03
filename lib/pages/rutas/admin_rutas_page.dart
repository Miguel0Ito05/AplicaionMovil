import '../api/api_service.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminRutasPage extends StatefulWidget {
  const AdminRutasPage({super.key});

  @override
  State<AdminRutasPage> createState() => _AdminRutasPageState();
}

class _AdminRutasPageState extends State<AdminRutasPage> {
  // ignore: unused_field
  GoogleMapController? _controller;
  List<LatLng> puntosRuta = [];

  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(3.8801, -77.0311),
    zoom: 14,
  );

  // 🔹 Agrega punto sin recargar todo el mapa
  void _agregarPunto(LatLng pos) {
    puntosRuta.add(pos);
    setState(() {}); // solo redibuja los polylines/markers
  }

  // 🔹 Guardar la ruta en la API
  void _guardarRuta() {
    final TextEditingController _nombreCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nombre de la ruta"),
          content: TextField(
            controller: _nombreCtrl,
            decoration: const InputDecoration(hintText: "Ej: Ruta Barrio X"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_nombreCtrl.text.isNotEmpty && puntosRuta.isNotEmpty) {
                  Navigator.pop(context); // cerrar el diálogo

                  // Convertimos los puntos a formato API
                  final puntos = puntosRuta
                      .map((p) => {'lat': p.latitude, 'lng': p.longitude})
                      .toList();

                  // Llamar a la API
                  bool ok = await ApiService.crearRuta(
                    _nombreCtrl.text,
                    puntos,
                  );

                  if (ok) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("✅ Ruta guardada exitosamente en la API"),
                      ),
                    );

                    // 👇 Asegura usar el Navigator raíz
                    if (context.mounted) {
                      Navigator.of(
                        context,
                        rootNavigator: true,
                      ).pushReplacementNamed('/rutas');
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("❌ Error al guardar la ruta en la API"),
                      ),
                    );
                  }
                }
              },
              child: const Text("Guardar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Crear nueva ruta")),
      body: GoogleMap(
        initialCameraPosition: _initialPosition,
        onMapCreated: (controller) => _controller = controller,
        onTap: _agregarPunto,
        polylines: {
          Polyline(
            polylineId: const PolylineId("nuevaRuta"),
            width: 5,
            color: Colors.blue,
            points: puntosRuta,
          ),
        },
        markers: puntosRuta
            .map((p) => Marker(markerId: MarkerId(p.toString()), position: p))
            .toSet(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _guardarRuta,
        label: const Text("Guardar"),
        icon: const Icon(Icons.save),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}

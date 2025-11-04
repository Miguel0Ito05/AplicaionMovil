/*import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminRutasPage extends StatefulWidget {
  const AdminRutasPage({super.key});

  @override
  State<AdminRutasPage> createState() => _AdminRutasPageState();
}

class _AdminRutasPageState extends State<AdminRutasPage> {
  late GoogleMapController _controller;
  final List<LatLng> _puntos = [];
  Set<Polyline> _polylines = {};

  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(3.8801, -77.0311),
    zoom: 14,
  );

  void _agregarPunto(LatLng punto) {
    setState(() {
      _puntos.add(punto);
      _polylines = {
        Polyline(
          polylineId: const PolylineId("nuevaRuta"),
          color: Colors.red,
          width: 5,
          points: _puntos,
        ),
      };
    });
  }

  void _guardarRuta() async {
    if (_puntos.isEmpty) return;

    TextEditingController nombreCtrl = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nombre de la ruta"),
          content: TextField(
            controller: nombreCtrl,
            decoration:
                const InputDecoration(hintText: "Ej: Ruta barrio centro"),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context, {
                  'nombre': nombreCtrl.text,
                  'coordenadas': _puntos
                      .map((p) => {'lat': p.latitude, 'lng': p.longitude})
                      .toList()
                });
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
      appBar: AppBar(
        title: const Text("Crear nueva ruta"),
      ),
      body: GoogleMap(
        initialCameraPosition: _initialPosition,
        onTap: _agregarPunto,
        onMapCreated: (controller) {
          _controller = controller;
        },
        polylines: _polylines,
      ),

      
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _guardarRuta,
        label: const Text("Guardar"),
        icon: const Icon(Icons.save),
        backgroundColor: Colors.green,
        
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
*/
import '../api/api_service.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminRutasPage extends StatefulWidget {
  const AdminRutasPage({super.key});

  @override
  State<AdminRutasPage> createState() => _AdminRutasPageState();
}

class _AdminRutasPageState extends State<AdminRutasPage> {
  late GoogleMapController _controller;
  List<LatLng> puntosRuta = [];

  final CameraPosition _initialPosition = const CameraPosition(
    target: LatLng(3.8801, -77.0311),
    zoom: 14,
  );

  void _guardarRuta() {
    TextEditingController _nombreCtrl = TextEditingController();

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
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_nombreCtrl.text.isNotEmpty && puntosRuta.isNotEmpty) {
                  Navigator.pop(context);

                  // Convertimos los puntos a un formato compatible con la API
                  final puntos = puntosRuta
                      .map((p) => {'lat': p.latitude, 'lng': p.longitude})
                      .toList();

                  // 🔥 Llamada a la API
                  bool ok = await ApiService.crearRuta(
                    _nombreCtrl.text,
                    puntos,
                  );

                  if (ok) {
                    // ✅ Si la API responde correctamente
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("✅ Ruta guardada exitosamente en la API"),
                      ),
                    );

                    // Retornamos la nueva ruta a la pantalla anterior
                    Navigator.pop(context, {
                      'nombre': _nombreCtrl.text,
                      'coordenadas': puntos,
                    });
                  } else {
                    // ❌ Si falla el guardado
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
        onTap: (pos) {
          setState(() {
            puntosRuta.add(pos);
          });
        },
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
        backgroundColor: Colors.green,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}


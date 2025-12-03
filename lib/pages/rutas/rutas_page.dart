import 'package:flutter/material.dart';
import '../api/api_service.dart';

class RutasPage extends StatefulWidget {
  const RutasPage({super.key});

  @override
  State<RutasPage> createState() => _RutasPageState();
}

class _RutasPageState extends State<RutasPage> {
  List<dynamic> rutas = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarRutas();
  }

  Future<void> cargarRutas() async {
    final data = await ApiService.obtenerRutas();
    setState(() {
      rutas = data;
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestión de Rutas"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  ElevatedButton.icon(
                    onPressed: () async {
                      final nuevaRuta = await Navigator.pushNamed(
                        context,
                        '/adminRutas',
                      );

                      if (nuevaRuta != null) {
                        cargarRutas();
                      }
                    },
                    icon: const Icon(Icons.add_location_alt),
                    label: const Text(
                      "Crear nueva ruta",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 5, 218, 111),
                      foregroundColor: Colors.black,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Expanded(
                    child: rutas.isEmpty
                        ? const Center(
                            child: Text(
                              "No hay rutas registradas aún.",
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: rutas.length,
                            itemBuilder: (context, index) {
                              final ruta = rutas[index];
                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                elevation: 2,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ListTile(
                                  leading: const Icon(
                                    Icons.route,
                                    color: Color.fromARGB(255, 5, 218, 111),
                                  ),
                                  title: Text(
                                    ruta['nombre_ruta'] ?? 'Ruta sin nombre',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Creada el: ${ruta['created_at'] ?? '-'}",
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  trailing: const Icon(
                                    Icons.arrow_forward_ios,
                                    size: 16,
                                    color: Colors.black54,
                                  ),
                                  onTap: () {
                                    Navigator.pushNamed(
                                      context,
                                      '/mapaRuta',
                                      arguments: ruta,
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}

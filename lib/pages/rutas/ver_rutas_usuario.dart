// RUTAS SOLO CONSULTA (USUARIO)

import 'package:aplicacionmovil/pages/home/mapa_con_rutas_page_usuario.dart';
import 'package:flutter/material.dart';
import '../api/api_service.dart';

class RutasUsuarioPage extends StatefulWidget {
  const RutasUsuarioPage({super.key});

  @override
  State<RutasUsuarioPage> createState() => _RutasUsuarioPageState();
}

class _RutasUsuarioPageState extends State<RutasUsuarioPage> {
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
        title: const Text("Rutas Disponibles"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(20),
              child: rutas.isEmpty
                  ? const Center(
                      child: Text(
                        "No hay rutas disponibles.",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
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
                              Icons.map,
                              size: 20,
                              color: Colors.black54,
                            ),

                            // 📍 Al tocar → abrir mapa con la ruta seleccionada
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MapaRutaPage1(ruta: ruta),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
            ),
    );
  }
}

/*import 'package:flutter/material.dart';
import 'package:aplicacionmovil/pages/api/api_service.dart';
import 'package:aplicacionmovil/pages/rutas/ver_ruta_page.dart';

class RutasListPage extends StatefulWidget {
  const RutasListPage({super.key});

  @override
  State<RutasListPage> createState() => _RutasListPageState();
}

class _RutasListPageState extends State<RutasListPage> {
  bool cargando = true;
  List<dynamic> rutas = [];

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
    if (cargando) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Rutas guardadas")),
      body: rutas.isEmpty
          ? const Center(child: Text("No hay rutas guardadas"))
          : ListView.builder(
              itemCount: rutas.length,
              itemBuilder: (context, index) {
                final ruta = rutas[index];
                return ListTile(
                  leading: const Icon(Icons.map, color: Colors.green),
                  title: Text(ruta['nombre_ruta']),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VerRutaPage(rutaId: ruta['id']),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}
Quitar est comentario
*/ 
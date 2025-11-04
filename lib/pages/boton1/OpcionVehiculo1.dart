import 'package:aplicacionmovil/pages/boton1/Opcionvehiculo2.dart';
import 'package:aplicacionmovil/widgets/clave.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Opcionvehiculo1 extends StatefulWidget {
  const Opcionvehiculo1({super.key});

  @override
  State<Opcionvehiculo1> createState() => _Boton1State();
}

class _Boton1State extends State<Opcionvehiculo1> {
  List<dynamic> vehiculos = [];
  bool loading = true;
  bool conectado = false;
  String mensajeError = '';

  @override
  void initState() {
    super.initState();
    fetchVehiculos();
  }

  Future<void> fetchVehiculos() async {
    setState(() {
      loading = true;
      mensajeError = '';
    });

    try {
      debugPrint(
        "📡 Consultando vehículos con perfil_id=${PerfilSesion.perfilId}",
      );

      final url = Uri.parse(
        "http://apirecoleccion.gonzaloandreslucio.com/api/vehiculos?perfil_id=${PerfilSesion.perfilId}",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        //
        final data = json.decode(response.body);
        setState(() {
          vehiculos = data["data"];

          conectado = true;
          loading = false;
        });
      } else {
        //  API respondió pero con error
        setState(() {
          conectado = false;
          loading = false;
          mensajeError =
              'Error ${response.statusCode}: No se pudo obtener la información';
        });
      }
    } catch (e) {
      // Error de red o conexión
      setState(() {
        conectado = false;
        loading = false;
        mensajeError = 'Error de conexión: $e';
      });
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Listado de Vehículos"),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchVehiculos,
            tooltip: "Actualizar lista",
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : mensajeError.isNotEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 40),
                  const SizedBox(height: 10),
                  Text(
                    mensajeError,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: fetchVehiculos,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("Reintentar"),
                  ),
                ],
              ),
            )
          : vehiculos.isEmpty
          ? const Center(
              child: Text(
                "No hay vehículos registrados.",
                style: TextStyle(fontSize: 16),
              ),
            )
          : Column(
              children: [
                Container(
                  width: double.infinity,
                  color: conectado ? Colors.greenAccent : Colors.redAccent,
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    conectado ? "🟢 Conectado a la API" : "🔴 Sin conexión",
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: vehiculos.length,
                    itemBuilder: (context, index) {
                      final v = vehiculos[index];
                      return Card(
                        color: const Color.fromARGB(255, 230, 255, 240),
                        margin: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: ListTile(
                          leading: const Icon(
                            Icons.directions_car,
                            color: Colors.black,
                          ),
                          title: Text(
                            "${v['marca']} - ${v['placa']}",
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          subtitle: Text("Modelo: ${v['modelo']}"),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    Opcionvehiculo2(idVehiculo: v['id']),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

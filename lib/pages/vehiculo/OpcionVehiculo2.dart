import 'package:aplicacionmovil/pages/api/api_service.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Opcionvehiculo2 extends StatefulWidget {
  final String idVehiculo;

  const Opcionvehiculo2({super.key, required this.idVehiculo});

  @override
  State<Opcionvehiculo2> createState() => _Opcionvehiculo2State();
}

class _Opcionvehiculo2State extends State<Opcionvehiculo2> {
  Map<String, dynamic>? vehiculo;
  bool loading = true;
  bool conectado = false;
  String mensajeError = '';

  @override
  void initState() {
    super.initState();
    fetchDetalleVehiculo();
  }

  Future<void> fetchDetalleVehiculo() async {
    setState(() {
      loading = true;
      mensajeError = '';
    });

    try {
      final url = Uri.parse(
        "https://apirecoleccion.gonzaloandreslucio.com/api/vehiculos/${widget.idVehiculo}?perfil_id=${ApiService.perfilId}",
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          vehiculo = data;
          conectado = true;
          loading = false;
        });
      } else {
        setState(() {
          conectado = false;
          loading = false;
          mensajeError =
              'Error ${response.statusCode}: No se pudo obtener la información';
        });
      }
    } catch (e) {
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
        title: const Text("Detalle del Vehículo"),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: fetchDetalleVehiculo,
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
                    onPressed: fetchDetalleVehiculo,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                    child: const Text("Reintentar"),
                  ),
                ],
              ),
            )
          : vehiculo == null
          ? const Center(child: Text("Sin datos disponibles"))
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
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Card(
                      color: const Color.fromARGB(255, 230, 255, 240),
                      elevation: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "🚗 ${vehiculo!['marca']}",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text("Modelo: ${vehiculo!['modelo']}"),
                            Text("Matricula: ${vehiculo!['placa']}"),

                            const Divider(height: 25),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

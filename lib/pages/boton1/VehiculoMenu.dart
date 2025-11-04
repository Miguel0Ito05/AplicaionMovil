import 'package:aplicacionmovil/pages/boton1/OpcionVehiculo1.dart';
import 'package:aplicacionmovil/pages/boton1/Opcionvehiculo2.dart';
import 'package:flutter/material.dart';

class VehiculoMenu extends StatelessWidget {
  const VehiculoMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestión de Vehículos"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Selecciona una opción:',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),

              // ✅ Opción 1: listar vehículos
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Opcionvehiculo1(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Lista de Vehículos'),
              ),
              const SizedBox(height: 20),

              // Opción 2: Detalle de Vehículo
            ],
          ),
        ),
      ),
    );
  }
}

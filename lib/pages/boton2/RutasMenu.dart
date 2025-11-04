import 'package:aplicacionmovil/pages/boton2/OpcionRutas1.dart';
import 'package:flutter/material.dart';

class RutasMenu extends StatelessWidget {
  const RutasMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Gestión de Rutas"),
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

              // ✅ Opción 1: listar Rutas
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OpcionRutas1(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Lista de Ruta'),
              ),
              const SizedBox(height: 20),

              // Opción 2: Detalle de Ruta
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OpcionRutas1(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Detalle de Ruta'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

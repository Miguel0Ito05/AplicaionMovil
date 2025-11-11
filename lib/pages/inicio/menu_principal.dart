import 'package:flutter/material.dart';

class MenuPrincipal extends StatelessWidget {
  const MenuPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bienvenido'),
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 5, 218, 111),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '¿Qué quieres ver?',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            _boton(context, 'Rutas', const Color.fromARGB(255, 5, 218, 111), '/rutas'),
            const SizedBox(height: 20),
            _boton(context, 'Vehículos', Color.fromARGB(255, 5, 218, 111), '/adminRutas'),
            const SizedBox(height: 20),
            _boton(context, 'Detalles', Color.fromARGB(255, 5, 218, 111), '/home'),
          ],
        ),
      ),
    );
  }

  Widget _boton(BuildContext context, String texto, Color color, String ruta) {
    return SizedBox(
      width: 220,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () => Navigator.pushNamed(context, ruta),
        child: Text(
          texto,
          style: const TextStyle(fontSize: 18, color: Colors.white),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class Boton2 extends StatelessWidget {
  const Boton2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Conductores"),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
      ),
      body: const Center(
        child: Text(
          "Aquí irá la lista de conductores.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

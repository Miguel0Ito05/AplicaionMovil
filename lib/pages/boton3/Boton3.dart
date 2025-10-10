import 'package:flutter/material.dart';

class Boton3 extends StatelessWidget {
  const Boton3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reportes"),
        backgroundColor: const Color.fromARGB(255, 5, 218, 111),
      ),
      body: const Center(
        child: Text(
          "Aquí se mostrarán los reportes.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

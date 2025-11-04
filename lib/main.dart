import 'package:flutter/material.dart';
import 'package:aplicacionmovil/pages/rutas/rutas_page.dart';
import 'package:aplicacionmovil/pages/home/home_page.dart';
import 'package:aplicacionmovil/pages/inicio/inicio.dart';
import 'package:aplicacionmovil/pages/home/mapa_page.dart';
import 'package:aplicacionmovil/pages/rutas/admin_rutas_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/inicio',

      /* routes: {
        '/inicio': (context) => const IniFcio(),
        '/home': (context) => const HomePage(),
      },*/
      routes: {
        '/inicio': (context) => const Inicio(),
        '/home': (context) => const MapaPage(),
        '/rutas': (context) => const RutasPage(), // 👈 agrega esta línea
        '/adminRutas': (context) => const AdminRutasPage(),
      },
    );
  }
}

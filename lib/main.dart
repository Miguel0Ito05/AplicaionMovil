import 'package:flutter/material.dart';
//import 'package:aplicacionmovil/pages/home/home_page.dart';
import 'package:aplicacionmovil/pages/inicio/inicio.dart';
import 'package:aplicacionmovil/pages/home/mapa_page.dart';
import 'package:aplicacionmovil/pages/rutas/admin_rutas_page.dart';
import 'package:aplicacionmovil/pages/rutas/rutas_page.dart';
import 'package:aplicacionmovil/pages/inicio/menu_principal.dart';
import 'package:aplicacionmovil/pages/rutas/mapa_ruta_page.dart';
import 'package:aplicacionmovil/pages/home/mapa_con_rutas_page.dart';
import 'package:aplicacionmovil/pages/Registro/registro.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //initialRoute: '/inicio',
      //initialRoute: '/menu',
      initialRoute: '/mapaConRutas',

      routes: {
        '/mapaConRutas': (context) => const MapaConRutasPage(),
        '/menu': (context) => const MenuPrincipal(),
        '/inicio': (context) => const Inicio(),
        '/home': (context) => const MapaPage(),
        '/adminRutas': (context) => const AdminRutasPage(),
        '/registro': (context) => const Registro(),
        '/rutas': (context) => const RutasPage(), // 👈 agrega esta línea
        '/mapaRuta': (context) => const MapaRutaPage(),
      },
    );
  }
}

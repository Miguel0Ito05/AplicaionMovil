import 'package:aplicacionmovil/pages/rutas/ver_rutas_usuario.dart';
import 'package:aplicacionmovil/pages/vehiculo/OpcionVehiculo.dart';
import 'package:flutter/material.dart';
import 'package:aplicacionmovil/pages/inicio/inicio.dart';
import 'package:aplicacionmovil/pages/home/mapa_page.dart';
import 'package:aplicacionmovil/pages/rutas/admin_rutas_page.dart';
import 'package:aplicacionmovil/pages/rutas/rutas_page.dart';

import 'package:aplicacionmovil/pages/rutas/mapa_ruta_page.dart';
import 'package:aplicacionmovil/pages/home/mapa_con_rutas_page.dart';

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

      //initialRoute: '/menu',
      //initialRoute: '/mapaConRutas',
      routes: {
        '/mapaConRutas': (context) => const MapaConRutasPage(),

        '/inicio': (context) => const Inicio(),
        '/home': (context) =>
            const MapaPage(), // despues de seleccionar iniciar sin registro
        '/adminRutas': (context) => const AdminRutasPage(),
        '/registrovehiculo': (context) => const Opcionvehiculo1(),
        '/rutas': (context) => const RutasPage(), // 👈 agrega esta línea
        '/mapaRuta': (context) => const MapaRutaPage(),
        '/MapaRutaPage': (context) => const MapaConRutasPage(),

        '/rutasUsuario': (context) => const RutasUsuarioPage(),
      },
    );
  }
}

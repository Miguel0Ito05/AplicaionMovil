/*import 'package:flutter/material.dart';

class RutasPage extends StatelessWidget {
  const RutasPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> rutas = [
      {
        'nombre': 'Ruta 1 - Barrio El Jorge',
        'coordenadas': [
          {'lat': 3.8801, 'lng': -77.0311},
          {'lat': 3.8830, 'lng': -77.0300},
          {'lat': 3.8855, 'lng': -77.0280},
        ],
      },
      {
        'nombre': 'Ruta 2 - Cascajal',
        'coordenadas': [
          {'lat': 3.8801, 'lng': -77.0311},
          {'lat': 3.8780, 'lng': -77.0335},
          {'lat': 3.8755, 'lng': -77.0355},
        ],
      },
      {
        'nombre': 'Ruta 3 - Juan XXIII',
        'coordenadas': [
          {'lat': 3.8801, 'lng': -77.0311},
          {'lat': 3.8822, 'lng': -77.0340},
          {'lat': 3.8840, 'lng': -77.0360},
        ],
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Rutas de recolección'), actions: []),

      body: Column(
        children: [
          // ✅ Botón en el lado izquierdo
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton.icon(
                /*onPressed: () {
                  Navigator.pushNamed(context, '/adminRutas');
                },*/
                onPressed: () async {
                  final nuevaRuta = await Navigator.pushNamed(
                    context,
                    '/adminRutas',
                  );

                  if (nuevaRuta != null) {
                    rutas.add(nuevaRuta as Map<String, dynamic>);
                  }
                  (context as Element).reassemble();
                },

                icon: const Icon(Icons.add_location_alt),
                label: const Text("Administrar rutas"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
            ),
          ),

          const Divider(),

          // ✅ Lista de rutas
          Expanded(
            child: ListView.builder(
              itemCount: rutas.length,
              itemBuilder: (context, index) {
                final ruta = rutas[index];
                return ListTile(
                  leading: const Icon(Icons.route, color: Colors.green),
                  title: Text(ruta['nombre']),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context, ruta['coordenadas']);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
*/

import 'package:flutter/material.dart';

class RutasPage extends StatefulWidget {
  const RutasPage({super.key});

  @override
  State<RutasPage> createState() => _RutasPageState();
}

class _RutasPageState extends State<RutasPage> {
  List<Map<String, dynamic>> rutas = [
    {
      'nombre': 'Ruta 1 - Barrio El Jorge',
      'coordenadas': [
        {'lat': 3.8801, 'lng': -77.0311},
        {'lat': 3.8830, 'lng': -77.0300},
        {'lat': 3.8855, 'lng': -77.0280},
      ],
    },
    {
      'nombre': 'Ruta 2 - Cascajal',
      'coordenadas': [
        {'lat': 3.8801, 'lng': -77.0311},
        {'lat': 3.8780, 'lng': -77.0335},
        {'lat': 3.8755, 'lng': -77.0355},
      ],
    },
    {
      'nombre': 'Ruta 3 - Juan XXIII',
      'coordenadas': [
        {'lat': 3.8801, 'lng': -77.0311},
        {'lat': 3.8822, 'lng': -77.0340},
        {'lat': 3.8840, 'lng': -77.0360},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rutas de recolección')),

      body: Column(
        children: [
          // ✅ Botón "Administrar rutas"
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: ElevatedButton.icon(
                onPressed: () async {
                  final nuevaRuta = await Navigator.pushNamed(
                    context,
                    '/adminRutas',
                  );

                  if (nuevaRuta != null) {
                    setState(() {
                      rutas.add(nuevaRuta as Map<String, dynamic>);
                    });
                  }
                },
                icon: const Icon(Icons.add_location_alt),
                label: const Text("Administrar rutas"),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              ),
            ),
          ),

          const Divider(),
          
          // ✅ Listado dinámico de rutas
          Expanded(
            child: ListView.builder(
              itemCount: rutas.length,
              itemBuilder: (context, index) {
                final ruta = rutas[index];
                return ListTile(
                  leading: const Icon(Icons.route, color: Colors.green),
                  title: Text(ruta['nombre']),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.pop(context, ruta['coordenadas']);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

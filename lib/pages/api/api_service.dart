
/*
class ApiService {
  static const String baseUrl = "http://apirecoleccion.gonzaloandreslucio.com/api";
  static const String perfilId = "18851282-1a08-42b7-9384-243cc2ead444";

  // Crear una nueva ruta con geometría (GeoJSON)
  static Future<bool> crearRuta(String nombreRuta, List<Map<String, double>> coordenadas) async {
    final url = Uri.parse("$baseUrl/rutas");
    
    final geoJson = {
      "type": "LineString",
      "coordinates": coordenadas
          .map((coord) => [coord["lng"], coord["lat"]])
          .toList(),
    };

    final body = jsonEncode({
      "nombre_ruta": nombreRuta,
      "perfil_id": perfilId,
      "shape": geoJson,
    });

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: body,
    );

    print("📡 Enviando a API: $body");
    print("📩 Respuesta: ${response.statusCode} → ${response.body}");

    return response.statusCode == 201;
  }
}
*/

import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://apirecoleccion.gonzaloandreslucio.com/api";
  static const String perfilId = "18851282-1a08-42b7-9384-243cc2ead444";

  // 🔹 Crear una nueva ruta con geometría (GeoJSON)
  static Future<bool> crearRuta(String nombreRuta, List<Map<String, double>> coordenadas) async {
    final url = Uri.parse("$baseUrl/rutas");
    
    final geoJson = {
      "type": "LineString",
      "coordinates": coordenadas
          .map((coord) => [coord["lng"], coord["lat"]])
          .toList(),
    };

    final body = jsonEncode({
      "nombre_ruta": nombreRuta,
      "perfil_id": perfilId,
      "shape": geoJson,
    });

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: body,
    );

    print("📡 Enviando a API: $body");
    print("📩 Respuesta: ${response.statusCode} → ${response.body}");

    return response.statusCode == 201;
  }

  // 🔹 Obtener todas las rutas creadas por este perfil
  static Future<List<dynamic>> obtenerRutas() async {
    final url = Uri.parse('$baseUrl/rutas/perfil/$perfilId');
    final response = await http.get(url);

    print("📡 GET rutas → ${response.statusCode}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("✅ Rutas obtenidas: ${data.length}");
      return data;
    } else {
      print("⚠️ Error al obtener rutas: ${response.body}");
      return [];
    }
  }

  // 🔹 Obtener el detalle de una ruta específica (por su id)
  static Future<Map<String, dynamic>?> obtenerRutaDetalle(String id) async {
    final url = Uri.parse('$baseUrl/rutas/$id');
    final response = await http.get(url);

    print("📡 GET detalle ruta ($id) → ${response.statusCode}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("✅ Detalle ruta: ${data['nombre_ruta']}");
      return data;
    } else {
      print("⚠️ Error al obtener detalle de la ruta: ${response.body}");
      return null;
    }
  }
}

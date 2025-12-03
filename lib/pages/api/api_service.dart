import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "https://apirecoleccion.gonzaloandreslucio.com/api";
  static const String perfilId = "6dec00ba-c572-4677-b00a-34507f54097e";

  // 🔹 Crear una nueva ruta
  static Future<bool> crearRuta(
    String nombreRuta,
    List<Map<String, double>> coordenadas,
  ) async {
    final url = Uri.parse("$baseUrl/rutas");

    final geoJson = {
      "type": "LineString",
      "coordinates": coordenadas.map((c) => [c["lng"], c["lat"]]).toList(),
    };

    final body = jsonEncode({
      "nombre_ruta": nombreRuta,
      "perfil_id": perfilId,
      "shape": geoJson,
    });

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: body,
      );

      print("📡 POST $url");
      print("📤 Body: $body");
      print("📩 Respuesta: ${response.statusCode} → ${response.body}");

      if (response.statusCode == 201) {
        print("✅ Ruta creada exitosamente");
        return true;
      } else {
        print("⚠️ Error al crear ruta: ${response.body}");
        return false;
      }
    } catch (e) {
      print("🚨 Excepción al conectar con la API: $e");
      return false;
    }
  }

  // 🔹 Obtener todas las rutas de un perfil
  static Future<List<dynamic>> obtenerRutas() async {
    final url = Uri.parse("$baseUrl/rutas?perfil_id=$perfilId");

    try {
      final response = await http.get(url);
      print("📡 GET $url → ${response.statusCode}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("✅ Rutas obtenidas: ${data['data'].length}");
        return data['data']; // la API devuelve las rutas dentro de "data"
      } else {
        print("⚠️ Error al obtener rutas: ${response.body}");
        return [];
      }
    } catch (e) {
      print("🚨 Excepción al obtener rutas: $e");
      return [];
    }
  }

  // 🔹 Obtener detalle de una ruta específica
  static Future<Map<String, dynamic>?> obtenerRutaDetalle(String id) async {
    final url = Uri.parse('$baseUrl/rutas/$id');
    try {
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
    } catch (e) {
      print("🚨 Excepción al obtener detalle de la ruta: $e");
      return null;
    }
  }
}

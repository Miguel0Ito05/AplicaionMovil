import 'dart:convert';
import 'package:http/http.dart' as http;
import '../api/api_service.dart';

class VehicleService {
  static Future<List<dynamic>> obtenerVehiculos() async {
    final url = Uri.parse(
      "${ApiService.baseUrl}/vehiculos?perfil_id=${ApiService.perfilId}",
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      return data["data"]; // la API devuelve { current_page, data[] }
    } else {
      throw Exception("Error al obtener vehículos: ${response.statusCode}");
    }
  }
}

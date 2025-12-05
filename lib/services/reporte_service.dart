import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/reporte.dart';
import 'auth_service.dart';

class ReporteService {
  static const String baseUrl = 'https://proyect-meos.onrender.com/api';

  // Obtener reportes del usuario autenticado
  static Future<Map<String, dynamic>> getMisReportes() async {
    try {
      final headers = await AuthService.getHeaders();
      
      final response = await http.get(
        Uri.parse('$baseUrl/reportes/mis-reportes'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        final List<Reporte> reportes = (data['data'] as List)
            .map((json) => Reporte.fromJson(json))
            .toList();
        
        return {
          'success': true,
          'total': data['total'],
          'reportes': reportes,
        };
      } else {
        final error = jsonDecode(response.body);
        return {
          'success': false,
          'message': error['message'] ?? 'Error al cargar reportes'
        };
      }
    } catch (e) {
      return {
        'success': false,
        'message': 'Error de conexión: ${e.toString()}'
      };
    }
  }
}

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/alerta.dart';
import 'auth_service.dart';

class AlertaService {
  static const String baseUrl = 'https://proyect-meos.onrender.com/api';

  // Obtener alertas del usuario autenticado
  static Future<Map<String, dynamic>> getMisAlertas() async {
    try {
      final headers = await AuthService.getHeaders();
      
      final response = await http.get(
        Uri.parse('$baseUrl/alertas/mis-alertas'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        
        final List<Alerta> alertas = (data['data'] as List)
            .map((json) => Alerta.fromJson(json))
            .toList();
        
        return {
          'success': true,
          'total': data['total'],
          'alertas': alertas,
        };
      } else {
        final error = jsonDecode(response.body);
        return {
          'success': false,
          'message': error['message'] ?? 'Error al cargar alertas'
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

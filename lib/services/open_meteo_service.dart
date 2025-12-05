import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenMeteoService {
  // Coordenadas de Santa Cruz de la Sierra, Bolivia
  static const double latitude = -17.7833;
  static const double longitude = -63.1821;
  
  static const String baseUrl = 'https://air-quality-api.open-meteo.com/v1/air-quality';

  // Obtener datos de calidad del aire actuales
  static Future<Map<String, dynamic>> getAirQuality() async {
    try {
      final url = Uri.parse(
        '$baseUrl?latitude=$latitude&longitude=$longitude'
        '&current=pm10,pm2_5,nitrogen_dioxide,ozone'
        '&timezone=America/La_Paz'
      );

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final current = data['current'];
        
        return {
          'success': true,
          'pm2_5': current['pm2_5']?.toStringAsFixed(1) ?? '0.0',
          'pm10': current['pm10']?.toStringAsFixed(1) ?? '0.0',
          'nitrogen_dioxide': current['nitrogen_dioxide']?.toStringAsFixed(1) ?? '0.0',
          'ozone': current['ozone']?.toStringAsFixed(1) ?? '0.0',
          'time': current['time'] ?? '',
        };
      } else {
        return {
          'success': false,
          'message': 'Error al obtener datos de calidad del aire'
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

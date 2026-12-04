import 'dart:convert';
import 'package:http/http.dart' as http;
class WeatherInfo { final double temperature; final String description; const WeatherInfo(this.temperature, this.description); }
class WeatherService {
  final http.Client client;
  WeatherService({http.Client? client}) : client = client ?? http.Client();
  Future<WeatherInfo> forecast(double latitude, double longitude) async {
    final uri = Uri.https('api.open-meteo.com', '/v1/forecast', {'latitude': '$latitude', 'longitude': '$longitude', 'current': 'temperature_2m'});
    final response = await client.get(uri).timeout(const Duration(seconds: 8));
    if (response.statusCode != 200) throw Exception('Serviço indisponível');
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final current = json['current'] as Map<String, dynamic>?;
    final temp = current?['temperature_2m'];
    if (temp is! num) throw const FormatException('Resposta inválida');
    return WeatherInfo(temp.toDouble(), 'Temperatura atual');
  }
}

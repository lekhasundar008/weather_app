
import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String apiKey = "6ffe5ee4721c4ae88f8144408250712";

 
  Future<Map<String, dynamic>?> fetchWeather(String city) async {
    final url =
        "https://api.weatherapi.com/v1/current.json?key=$apiKey&q=$city";

    final res = await http.get(Uri.parse(url));
    print("CURRENT WEATHER: ${res.body}");

    if (res.statusCode != 200) return null;

    return jsonDecode(res.body);
  }

  
  Future<List<dynamic>?> fetchForecast(String city, {int days = 4}) async {
    final url =
        "https://api.weatherapi.com/v1/forecast.json?key=$apiKey&q=$city&days=$days";

    final res = await http.get(Uri.parse(url));
    print("FORECAST: ${res.body}");

    if (res.statusCode != 200) return null;

    final decoded = jsonDecode(res.body);

    return decoded["forecast"]["forecastday"];
  }
}

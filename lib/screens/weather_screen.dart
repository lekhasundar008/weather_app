import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class WeatherScreen extends StatefulWidget {
  final String city;
  const WeatherScreen({super.key, required this.city});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final WeatherService _api = WeatherService();

  Map<String, dynamic>? weather;
  List<dynamic>? forecast;

  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    weather = await _api.fetchWeather(widget.city);
    
    forecast = await _api.fetchForecast(widget.city, days: 5);


    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade700,
      body: SafeArea(
        child: loading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.white),
              )
            : buildWeatherUI(),
      ),
    );
  }

  Widget buildWeatherUI() {
    final city = weather!["location"]["name"];

    final region = weather!["location"]["region"];
    final country = weather!["location"]["country"];

    final temp = weather!["current"]["temp_c"];
    final desc = weather!["current"]["condition"]["text"];
    final icon = "https:${weather!["current"]["condition"]["icon"]}";

    final max = forecast![0]["day"]["maxtemp_c"];
    final min = forecast![0]["day"]["mintemp_c"];

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          
          Align(
            alignment: Alignment.topLeft,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
          ),

          const SizedBox(height: 4),

          
          Image.network(icon, width: 140, height: 140),
          Text(
            "$city",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 80,
              fontWeight: FontWeight.bold,
            ),
          ),
         
          Text(
            "$temp°",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 80,
              fontWeight: FontWeight.bold,
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "▲ $max°  ",
                style: const TextStyle(color: Colors.red, fontSize: 18),
              ),
              Text(
                "▼ $min°",
                style: const TextStyle(color: Colors.cyanAccent, fontSize: 18),
              ),
            ],
          ),

          const SizedBox(height: 4),

          Text(
            toTitleCase(desc),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 4),

        
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              forecast!.length,
              (i) => forecastCard(forecast![i]),
            ),
          ),


        ],
      ),
    );
  }


Widget forecastCard(dynamic item) {
  final icon = "https:${item["day"]["condition"]["icon"]}";
  final temp = item["day"]["avgtemp_c"];

  final date = item["date"];
  final weekday = getWeekday(date);

  return Container(
    padding: const EdgeInsets.all(8),
    width: 60,
    decoration: BoxDecoration(
      color: Colors.cyan,
      borderRadius: BorderRadius.circular(8),
    ),

    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        
        Text(
          weekday,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),

        const SizedBox(height: 4),

       
        Image.network(icon, width: 40),

        const SizedBox(height: 4),

       
        Text(
          "$temp°",
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ],
    ),
  );
}
String toTitleCase(String text) {
   if (text.isEmpty) return text;
   return text
       .split(" ")
       .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(" ");
  }
  String getWeekday(String dateString) {
  final date = DateTime.parse(dateString);
 const weekdays = [
   "Mon", "Tue", "Wed", "Thur",
    "Fri", "Sat", "Sun"
  ];
  return weekdays[date.weekday - 1];
 }
}

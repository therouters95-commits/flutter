import 'package:flutter/material.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  @override
  _WeatherHomePageState createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  String selectedWeather = "Sunny";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Weather"), centerTitle: true),

      body: Column(
        children: [

          // 🔹 Weather Display (simple animation)
          Expanded(
            child: Center(
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 300),
                child: getWeatherIcon(),
              ),
            ),
          ),

          // 🔹 Buttons
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 10,
              children: [
                buildButton("Sunny", Icons.wb_sunny),
                buildButton("Cloudy", Icons.cloud),
                buildButton("Rainy", Icons.grain),
                buildButton("Snowy", Icons.ac_unit),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildButton(String weather, IconData icon) {
    return ElevatedButton(
      onPressed: () => setState(() => selectedWeather = weather),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon),
          SizedBox(width: 5),
          Text(weather),
        ],
      ),
    );
  }

  // 🔹 Simple animated icon (no controllers)
  Widget getWeatherIcon() {
    IconData icon;
    Color color;

    switch (selectedWeather) {
      case "Cloudy":
        icon = Icons.cloud;
        color = Colors.grey;
        break;
      case "Rainy":
        icon = Icons.grain;
        color = Colors.blue;
        break;
      case "Snowy":
        icon = Icons.ac_unit;
        color = Colors.lightBlue;
        break;
      default:
        icon = Icons.wb_sunny;
        color = Colors.orange;
    }

    return AnimatedScale(
      key: ValueKey(selectedWeather),
      duration: Duration(milliseconds: 300),
      scale: 1.2,
      child: Icon(icon, size: 120, color: color),
    );
  }
}
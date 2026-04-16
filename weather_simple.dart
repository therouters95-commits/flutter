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

class _WeatherHomePageState extends State<WeatherHomePage>
    with SingleTickerProviderStateMixin {
  String selectedWeather = "Sunny";
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Weather"), centerTitle: true),

      body: Column(
        children: [

          // 🔹 Weather Display
          Expanded(
            child: Center(
              child: AnimatedSwitcher(
                duration: Duration(milliseconds: 300),
                child: getWeatherWidget(),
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

  // 🔹 Tiny animations per weather
  Widget getWeatherWidget() {
    switch (selectedWeather) {

      case "Cloudy":
        return AnimatedBuilder(
          key: ValueKey("cloudy"),
          animation: controller,
          builder: (_, child) {
            return Transform.translate(
              offset: Offset(10 * controller.value, 0),
              child: child,
            );
          },
          child: Icon(Icons.cloud, size: 120, color: Colors.grey),
        );

      case "Rainy":
        return Stack(
          key: ValueKey("rainy"),
          alignment: Alignment.center,
          children: [
            Icon(Icons.cloud, size: 120, color: Colors.grey),
            AnimatedBuilder(
              animation: controller,
              builder: (_, child) {
                return Positioned(
                  top: 80 + controller.value * 40,
                  child: child!,
                );
              },
              child: Icon(Icons.grain, color: Colors.blue),
            ),
          ],
        );

      case "Snowy":
        return AnimatedBuilder(
          key: ValueKey("snowy"),
          animation: controller,
          builder: (_, child) {
            return Transform.translate(
              offset: Offset(0, 20 * controller.value),
              child: child,
            );
          },
          child: Icon(Icons.ac_unit, size: 120, color: Colors.lightBlue),
        );

      default: // Sunny
        return RotationTransition(
          key: ValueKey("sunny"),
          turns: controller,
          child: Icon(Icons.wb_sunny, size: 120, color: Colors.orange),
        );
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
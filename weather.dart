import 'package:flutter/material.dart';
import 'dart:math';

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
      appBar: AppBar(title: Text("Weather Animation"), centerTitle: true),
      body: Column(
        children: [
          // 🌤 Weather Display Area
          Expanded(child: Center(child: getWeatherWidget())),

          // 🔘 Buttons
          Padding(
            padding: const EdgeInsets.all(12),
            child: Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => selectedWeather = "Sunny"),
                  child: Text("Sunny ☀️"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => selectedWeather = "Cloudy"),
                  child: Text("Cloudy ☁️"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => selectedWeather = "Rainy"),
                  child: Text("Rainy 🌧"),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => selectedWeather = "Snowy"),
                  child: Text("Snowy ❄️"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget getWeatherWidget() {
    switch (selectedWeather) {
      case "Cloudy":
        return CloudyWidget();
      case "Rainy":
        return RainyWidget();
      case "Snowy":
        return SnowyWidget();
      default:
        return SunnyWidget();
    }
  }
}

// ☀️ SUNNY ANIMATION
class SunnyWidget extends StatefulWidget {
  @override
  _SunnyWidgetState createState() => _SunnyWidgetState();
}

class _SunnyWidgetState extends State<SunnyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: controller,
      child: Icon(Icons.wb_sunny, size: 120, color: Colors.orange),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

// ☁️ CLOUDY ANIMATION
class CloudyWidget extends StatefulWidget {
  @override
  _CloudyWidgetState createState() => _CloudyWidgetState();
}

class _CloudyWidgetState extends State<CloudyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    )..repeat(reverse: true);

    animation = Tween<double>(begin: -20, end: 20).animate(controller);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (_, child) {
        return Transform.translate(
          offset: Offset(animation.value, 0),
          child: Icon(Icons.cloud, size: 120, color: Colors.grey),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

// 🌧 RAINY ANIMATION
class RainyWidget extends StatefulWidget {
  @override
  _RainyWidgetState createState() => _RainyWidgetState();
}

class _RainyWidgetState extends State<RainyWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Icon(Icons.cloud, size: 120, color: Colors.grey),
        AnimatedBuilder(
          animation: controller,
          builder: (_, child) {
            return Positioned(
              top: 80 + controller.value * 50,
              child: Icon(Icons.grain, color: Colors.blue, size: 30),
            );
          },
        ),
      ],
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

// ❄️ SNOWY ANIMATION
class SnowyWidget extends StatefulWidget {
  @override
  _SnowyWidgetState createState() => _SnowyWidgetState();
}

class _SnowyWidgetState extends State<SnowyWidget>
    with SingleTickerProviderStateMixin {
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
    return Stack(
      alignment: Alignment.center,
      children: List.generate(5, (index) {
        return AnimatedBuilder(
          animation: controller,
          builder: (_, child) {
            return Positioned(
              top: controller.value * 200,
              left: 50.0 * index,
              child: Icon(Icons.ac_unit, color: Colors.lightBlue),
            );
          },
        );
      }),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

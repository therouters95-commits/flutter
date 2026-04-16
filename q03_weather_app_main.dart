
import 'package:flutter/material.dart';

void main() => runApp(const WeatherApp());

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const WeatherHomePage());
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});
  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController locationController = TextEditingController(text: 'Chennai');
  String climate = 'Sunny';
  double temperature = 32;

  IconData get climateIcon {
    switch (climate) {
      case 'Rainy':
        return Icons.umbrella;
      case 'Cloudy':
        return Icons.cloud;
      case 'Stormy':
        return Icons.thunderstorm;
      default:
        return Icons.wb_sunny;
    }
  }

  @override
  void dispose() {
    locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Weather App')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(controller: locationController, decoration: const InputDecoration(labelText: 'Location', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: climate,
              decoration: const InputDecoration(labelText: 'Climate', border: OutlineInputBorder()),
              items: ['Sunny', 'Rainy', 'Cloudy', 'Stormy']
                  .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                  .toList(),
              onChanged: (value) => setState(() => climate = value ?? 'Sunny'),
            ),
            const SizedBox(height: 12),
            Text('Temperature: ${temperature.toStringAsFixed(1)}°C'),
            Slider(value: temperature, min: 0, max: 50, onChanged: (v) => setState(() => temperature = v)),
            ElevatedButton(
              onPressed: () => setState(() => locationController.text = 'Current Location: Chennai'),
              child: const Text('Get Location and Display Weather Details'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Card(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(climateIcon, size: 72),
                      const SizedBox(height: 8),
                      Text(locationController.text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      Text('${temperature.toStringAsFixed(1)}°C', style: const TextStyle(fontSize: 32)),
                      Text(climate, style: const TextStyle(fontSize: 20)),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

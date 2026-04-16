
import 'package:flutter/material.dart';

void main() => runApp(const BMIApp());

class BMIApp extends StatelessWidget {
  const BMIApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const BMIPage());
  }
}

class BMIPage extends StatefulWidget {
  const BMIPage({super.key});
  @override
  State<BMIPage> createState() => _BMIPageState();
}

class _BMIPageState extends State<BMIPage> {
  double heightCm = 170;
  double weightKg = 65;

  double get bmi => weightKg / ((heightCm / 100) * (heightCm / 100));

  String get category {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }

  Color get bgColor {
    switch (category) {
      case 'Underweight':
        return Colors.lightBlue.shade100;
      case 'Normal':
        return Colors.green.shade100;
      case 'Overweight':
        return Colors.orange.shade100;
      default:
        return Colors.red.shade100;
    }
  }

  IconData get categoryIcon {
    switch (category) {
      case 'Underweight':
        return Icons.directions_walk;
      case 'Normal':
        return Icons.favorite;
      case 'Overweight':
        return Icons.warning;
      default:
        return Icons.health_and_safety;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: const Text('BMI Calculator Dashboard')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('Height: ${heightCm.toStringAsFixed(0)} cm'),
            Slider(value: heightCm, min: 100, max: 220, onChanged: (v) => setState(() => heightCm = v)),
            Text('Weight: ${weightKg.toStringAsFixed(0)} kg'),
            Slider(value: weightKg, min: 20, max: 150, onChanged: (v) => setState(() => weightKg = v)),
            const SizedBox(height: 16),
            Card(
              child: ListTile(
                leading: Icon(categoryIcon, size: 48),
                title: Text('BMI: ${bmi.toStringAsFixed(1)}'),
                subtitle: Text('$category - Maintain a healthy lifestyle and balanced routine.'),
              ),
            )
          ],
        ),
      ),
    );
  }
}

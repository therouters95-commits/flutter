import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const ColourMatchGameApp());

class ColourMatchGameApp extends StatelessWidget {
  const ColourMatchGameApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const ColourMatchGamePage());
  }
}

class ColourMatchGamePage extends StatefulWidget {
  const ColourMatchGamePage({super.key});
  @override
  State<ColourMatchGamePage> createState() => _ColourMatchGamePageState();
}

class _ColourMatchGamePageState extends State<ColourMatchGamePage> {
  final Random random = Random();
  final List<Color> colorList = [Colors.red, Colors.green, Colors.blue, Colors.yellow];
  late Color targetColor;
  late Color changingColor;
  int score = 0;

  @override
  void initState() {
    super.initState();
    targetColor = colorList.first;
    changingColor = colorList[1];
  }

  void changeColor() {
    setState(() {
      changingColor = colorList[random.nextInt(colorList.length)];
      if (changingColor == targetColor) {
        score += 1;
        targetColor = colorList[random.nextInt(colorList.length)];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gesture Based Colour Match Game')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Target Colour', style: TextStyle(fontSize: 22)),
            const SizedBox(height: 10),
            AnimatedContainer(duration: const Duration(milliseconds: 400), height: 100, width: 100, color: targetColor),
            const SizedBox(height: 30),
            const Text('Tap to Change', style: TextStyle(fontSize: 22)),
            const SizedBox(height: 10),
            GestureDetector(
              onTap: changeColor,
              child: AnimatedContainer(duration: const Duration(milliseconds: 400), height: 100, width: 100, color: changingColor),
            ),
            const SizedBox(height: 20),
            Text('Score: $score', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

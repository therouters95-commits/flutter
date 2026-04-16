import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const TapCircleGameApp());

class TapCircleGameApp extends StatelessWidget {
  const TapCircleGameApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const TapCircleGamePage());
  }
}

class TapCircleGamePage extends StatefulWidget {
  const TapCircleGamePage({super.key});
  @override
  State<TapCircleGamePage> createState() => _TapCircleGamePageState();
}

class _TapCircleGamePageState extends State<TapCircleGamePage> {
  final Random random = Random();
  Timer? timer;
  int score = 0;
  int timeLeft = 30;
  double left = 80;
  double top = 120;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      if (timeLeft > 0) {
        setState(() => timeLeft -= 1);
      }
    });
  }

  void moveCircle() {
    setState(() {
      score += 1;
      left = random.nextDouble() * 250;
      top = random.nextDouble() * 450;
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tap the Circle Game')),
      body: Stack(
        children: [
          Positioned(top: 20, left: 20, child: Text('Score: $score   Timer: $timeLeft', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          Positioned(
            left: left,
            top: top,
            child: GestureDetector(
              onTap: timeLeft > 0 ? moveCircle : null,
              child: const CircleAvatar(radius: 30, backgroundColor: Colors.pink),
            ),
          ),
        ],
      ),
    );
  }
}

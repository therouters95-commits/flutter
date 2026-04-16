import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const CatchBallApp());

class CatchBallApp extends StatelessWidget {
  const CatchBallApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const CatchBallPage());
  }
}

class CatchBallPage extends StatefulWidget {
  const CatchBallPage({super.key});
  @override
  State<CatchBallPage> createState() => _CatchBallPageState();
}

class _CatchBallPageState extends State<CatchBallPage> {
  final Random random = Random();
  Timer? timer;
  double ballX = 120;
  double ballY = 0;
  double paddleX = 120;
  double speed = 6;
  int score = 0;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(milliseconds: 60), (_) {
      setState(() {
        ballY += speed;
        if (ballY > 420) {
          if ((ballX - paddleX).abs() <= 60) {
            score += 1;
          } else {
            score -= 1;
          }
          ballY = 0;
          ballX = random.nextDouble() * 260;
        }
      });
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
      appBar: AppBar(title: const Text('Catch the Falling Ball')),
      body: Column(
        children: [
          const SizedBox(height: 8),
          Text('Score: $score', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          Text('Speed: ${speed.toStringAsFixed(1)}'),
          Slider(value: speed, min: 2, max: 14, onChanged: (v) => setState(() => speed = v)),
          Expanded(
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                setState(() {
                  paddleX = (paddleX + details.delta.dx).clamp(0, 280);
                });
              },
              child: Container(
                color: Colors.blueGrey.shade50,
                child: Stack(
                  children: [
                    Positioned(left: ballX, top: ballY, child: const CircleAvatar(radius: 20, backgroundColor: Colors.blue)),
                    Positioned(left: paddleX, bottom: 20, child: Container(width: 100, height: 16, color: Colors.black)),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}

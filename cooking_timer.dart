import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(CookingTimerApp());
}

class CookingTimerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CookingTimerPage(),
    );
  }
}

class CookingTimerPage extends StatefulWidget {
  @override
  _CookingTimerPageState createState() => _CookingTimerPageState();
}

class _CookingTimerPageState extends State<CookingTimerPage> {
  String selectedRecipe = "Rice";

  final Map<String, int> recipeTimes = {
    "Rice": 600,   // 10 min
    "Pasta": 480,  // 8 min
    "Cake": 900,   // 15 min
    "Egg": 300,    // 5 min
  };

  Timer? timer;
  int totalTime = 600;
  int remainingTime = 600;
  bool isRunning = false;

  @override
  void initState() {
    super.initState();
    totalTime = recipeTimes[selectedRecipe]!;
    remainingTime = totalTime;
  }

  void startTimer() {
    if (isRunning) return;

    isRunning = true;

    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime > 0) {
        setState(() {
          remainingTime--;
        });
      } else {
        timer.cancel();
        isRunning = false;
        showCompletionDialog();
      }
    });
  }

  void pauseTimer() {
    timer?.cancel();
    isRunning = false;
  }

  void resetTimer() {
    timer?.cancel();
    setState(() {
      remainingTime = totalTime;
      isRunning = false;
    });
  }

  void changeRecipe(String? value) {
    timer?.cancel();
    setState(() {
      selectedRecipe = value!;
      totalTime = recipeTimes[selectedRecipe]!;
      remainingTime = totalTime;
      isRunning = false;
    });
  }

  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return "$minutes:${secs.toString().padLeft(2, '0')}";
  }

  void showCompletionDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Done! 🍲"),
        content: Text("Your $selectedRecipe is ready!"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("OK"),
          )
        ],
      ),
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = 1 - (remainingTime / totalTime);

    return Scaffold(
      appBar: AppBar(
        title: Text("Cooking Timer"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🍽 Recipe Selection
            DropdownButton<String>(
              value: selectedRecipe,
              isExpanded: true,
              items: recipeTimes.keys.map((recipe) {
                return DropdownMenuItem(
                  value: recipe,
                  child: Text(recipe),
                );
              }).toList(),
              onChanged: changeRecipe,
            ),

            SizedBox(height: 30),

            // ⏱ Timer Display
            Text(
              formatTime(remainingTime),
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            // 📊 Progress Indicator
            LinearProgressIndicator(value: progress),

            SizedBox(height: 30),

            // 🎮 Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: startTimer,
                  child: Text("Start ▶"),
                ),
                ElevatedButton(
                  onPressed: pauseTimer,
                  child: Text("Pause ⏸"),
                ),
                ElevatedButton(
                  onPressed: resetTimer,
                  child: Text("Reset 🔄"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
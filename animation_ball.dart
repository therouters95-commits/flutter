import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BallAnimationScreen(),
    );
  }
}

class BallAnimationScreen extends StatefulWidget {
  @override
  _BallAnimationScreenState createState() => _BallAnimationScreenState();
}

class _BallAnimationScreenState extends State<BallAnimationScreen>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;
  late Animation<double> position;
  late Animation<double> scale;

  bool isAnimating = false;
  double speed = 1.0;

  Color selectedColor = Colors.blue;

  final Map<String, Color> colors = {
    "Blue": Colors.blue,
    "Red": Colors.red,
    "Green": Colors.green,
    "Orange": Colors.orange,
  };

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    );

    position = Tween<double>(begin: 0, end: 250).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );

    scale = Tween<double>(begin: 0.8, end: 1.5).animate(
      CurvedAnimation(parent: controller, curve: Curves.easeInOut),
    );

    controller.addListener(() {
      setState(() {});
    });

    controller.repeat(reverse: true);
    controller.stop();
  }

  void toggleAnimation() {
    setState(() {
      if (isAnimating) {
        controller.stop();
      } else {
        controller.repeat(reverse: true);
      }
      isAnimating = !isAnimating;
    });
  }

  void updateSpeed(double value) {
    setState(() {
      speed = value;

      // 🔹 Change duration based on slider
      controller.duration =
          Duration(milliseconds: (2000 ~/ speed));
      if (isAnimating) {
        controller.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Animated Ball")),
      body: Column(
        children: [

          // 🔽 ANIMATION AREA
          Expanded(
            child: Center(
              child: Transform.translate(
                offset: Offset(position.value, 0),
                child: Transform.scale(
                  scale: scale.value,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: selectedColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 🔽 CONTROLS
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [

                // ▶️ START / STOP BUTTON
                ElevatedButton(
                  onPressed: toggleAnimation,
                  child: Text(isAnimating ? "Stop" : "Start"),
                ),

                SizedBox(height: 10),

                // 🎚 SPEED SLIDER
                Row(
                  children: [
                    Text("Speed"),
                    Expanded(
                      child: Slider(
                        min: 0.5,
                        max: 3,
                        value: speed,
                        onChanged: updateSpeed,
                      ),
                    ),
                  ],
                ),

                // 🎨 COLOR DROPDOWN
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Color"),
                    DropdownButton<String>(
                      value: colors.keys.firstWhere(
                              (k) => colors[k] == selectedColor),
                      items: colors.keys.map((String key) {
                        return DropdownMenuItem(
                          value: key,
                          child: Text(key),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedColor = colors[value]!;
                        });
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
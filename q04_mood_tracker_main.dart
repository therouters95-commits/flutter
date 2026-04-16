
import 'package:flutter/material.dart';

void main() => runApp(const MoodTrackerApp());

class MoodTrackerApp extends StatelessWidget {
  const MoodTrackerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const MoodTrackerPage());
  }
}

class MoodTrackerPage extends StatefulWidget {
  const MoodTrackerPage({super.key});
  @override
  State<MoodTrackerPage> createState() => _MoodTrackerPageState();
}

class _MoodTrackerPageState extends State<MoodTrackerPage> {
  final List<String> moods = ['😊', '😔', '😎', '😴'];
  final List<String> weeklyMoodLog = ['😊', '😔', '😊', '😎', '😊', '😴', '😊'];
  String currentMood = '😊';

  Color get backgroundColor {
    switch (currentMood) {
      case '😔':
        return Colors.blue.shade100;
      case '😎':
        return Colors.orange.shade100;
      case '😴':
        return Colors.purple.shade100;
      default:
        return Colors.yellow.shade100;
    }
  }

  String get prominentMood {
    final Map<String, int> count = {};
    for (final mood in weeklyMoodLog) {
      count[mood] = (count[mood] ?? 0) + 1;
    }
    return count.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(title: const Text('Mood Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            const Text('Select Mood', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontFamily: 'serif')),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              children: moods.map((mood) {
                return ChoiceChip(
                  label: Text(mood, style: const TextStyle(fontSize: 24)),
                  selected: currentMood == mood,
                  onSelected: (_) {
                    setState(() {
                      currentMood = mood;
                      weeklyMoodLog.add(mood);
                      if (weeklyMoodLog.length > 7) {
                        weeklyMoodLog.removeAt(0);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Weekly Mood Analysis', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Wrap(spacing: 8, children: weeklyMoodLog.map((m) => Text(m, style: const TextStyle(fontSize: 30))).toList()),
                    const SizedBox(height: 12),
                    Text('Most prominent mood over the week: $prominentMood', style: const TextStyle(fontSize: 18)),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

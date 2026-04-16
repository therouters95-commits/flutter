
import 'package:flutter/material.dart';

void main() => runApp(const MoodQuotesApp());

class MoodQuotesApp extends StatelessWidget {
  const MoodQuotesApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const MoodQuotesPage());
  }
}

class MoodQuotesPage extends StatefulWidget {
  const MoodQuotesPage({super.key});
  @override
  State<MoodQuotesPage> createState() => _MoodQuotesPageState();
}

class _MoodQuotesPageState extends State<MoodQuotesPage> {
  String selectedMood = 'Happy';
  final Map<String, String> quotes = {
    'Happy': 'Keep smiling, your energy inspires everyone around you.',
    'Sad': 'Tough days do not last, but strong hearts do.',
    'Motivated': 'Take one more step today; progress compounds.',
    'Calm': 'Peace grows when you slow down and breathe.',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mood Based Inspirational Quotes Suggestor')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            DropdownButtonFormField<String>(
              value: selectedMood,
              decoration: const InputDecoration(labelText: 'Choose Mood', border: OutlineInputBorder()),
              items: quotes.keys.map((mood) => DropdownMenuItem(value: mood, child: Text(mood))).toList(),
              onChanged: (value) => setState(() => selectedMood = value ?? 'Happy'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: () => setState(() {}), child: const Text('Fetch Quote from HTTP Service (Mock)')),
            const SizedBox(height: 20),
            Expanded(
              child: Card(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(quotes[selectedMood] ?? '', textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontStyle: FontStyle.italic)),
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

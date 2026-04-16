
import 'package:flutter/material.dart';

void main() => runApp(const MemeGeneratorApp());

class MemeGeneratorApp extends StatelessWidget {
  const MemeGeneratorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const MemeGeneratorPage());
  }
}

class MemeGeneratorPage extends StatefulWidget {
  const MemeGeneratorPage({super.key});
  @override
  State<MemeGeneratorPage> createState() => _MemeGeneratorPageState();
}

class _MemeGeneratorPageState extends State<MemeGeneratorPage> {
  final TextEditingController topController = TextEditingController(text: 'TOP TEXT');
  final TextEditingController bottomController = TextEditingController(text: 'BOTTOM TEXT');
  final List<String> memeTemplates = [
    'Distracted Boyfriend',
    'Drake Hotline Bling',
    'Two Buttons',
    'Success Kid',
  ];
  int currentIndex = 0;

  @override
  void dispose() {
    topController.dispose();
    bottomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Meme Generation Application')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: topController,
              decoration: const InputDecoration(labelText: 'Top Text', border: OutlineInputBorder()),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: bottomController,
              decoration: const InputDecoration(labelText: 'Bottom Text', border: OutlineInputBorder()),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => setState(() => currentIndex = (currentIndex + 1) % memeTemplates.length),
              child: const Text('Fetch Memes Through API (Mock)'),
            ),
            const SizedBox(height: 16),
            Container(
              height: 320,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(topController.text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
                  Text(memeTemplates[currentIndex], style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  Text(bottomController.text, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black)),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Card(child: ListTile(title: const Text('Generated Meme'), subtitle: Text('Template: ${memeTemplates[currentIndex]}'))),
          ],
        ),
      ),
    );
  }
}

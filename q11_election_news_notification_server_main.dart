
import 'package:flutter/material.dart';

void main() => runApp(const ElectionNewsApp());

class ElectionNewsApp extends StatelessWidget {
  const ElectionNewsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const ElectionNewsPage());
  }
}

class ElectionNewsPage extends StatefulWidget {
  const ElectionNewsPage({super.key});
  @override
  State<ElectionNewsPage> createState() => _ElectionNewsPageState();
}

class _ElectionNewsPageState extends State<ElectionNewsPage> {
  bool subscribed = true;
  final List<String> updates = [
    'Chennai South: Candidate speech update',
    'Madurai Central: Counting booth alert',
    'Coimbatore North: Voter turnout increased',
    'Salem West: Constituency news flash',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Election News Notification Server')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            SwitchListTile(
              value: subscribed,
              onChanged: (value) => setState(() => subscribed = value),
              title: const Text('Subscribed User Notifications'),
              subtitle: const Text('Only subscribed users receive push updates'),
            ),
            const Card(
              child: ListTile(
                title: Text('Scalability Features'),
                subtitle: Text('Load balancing and caching support included conceptually for multi-user access'),
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: updates.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.campaign),
                      title: Text(updates[index]),
                      subtitle: Text(subscribed ? 'Notification sent to subscribers' : 'Not sent - user unsubscribed'),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

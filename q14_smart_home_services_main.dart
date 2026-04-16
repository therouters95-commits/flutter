
import 'package:flutter/material.dart';

void main() => runApp(const SmartHomeApp());

class SmartHomeApp extends StatelessWidget {
  const SmartHomeApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const SmartHomePage());
  }
}

class SmartHomePage extends StatefulWidget {
  const SmartHomePage({super.key});
  @override
  State<SmartHomePage> createState() => _SmartHomePageState();
}

class _SmartHomePageState extends State<SmartHomePage> {
  final Map<String, int> serviceRates = {
    'Cleaning': 500,
    'Plumbing': 700,
    'Electrical': 650,
    'Painting': 900,
    'AC Service': 1200,
  };
  final Set<String> selectedServices = {};
  String selectedSlot = '10:00 AM';
  String status = 'Pending';

  int get totalCost => selectedServices.fold(0, (sum, item) => sum + (serviceRates[item] ?? 0));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Home Services')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...serviceRates.entries.map((entry) {
            return CheckboxListTile(
              value: selectedServices.contains(entry.key),
              title: Text('${entry.key} - ₹${entry.value}'),
              subtitle: const Text('Professional rating: 4.5/5'),
              onChanged: (value) {
                setState(() {
                  if (value ?? false) {
                    selectedServices.add(entry.key);
                  } else {
                    selectedServices.remove(entry.key);
                  }
                });
              },
            );
          }),
          DropdownButtonFormField<String>(
            value: selectedSlot,
            decoration: const InputDecoration(labelText: 'Choose Time Slot', border: OutlineInputBorder()),
            items: ['10:00 AM', '2:00 PM', '6:00 PM']
                .map((slot) => DropdownMenuItem(value: slot, child: Text(slot)))
                .toList(),
            onChanged: (value) => setState(() => selectedSlot = value ?? '10:00 AM'),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: Text('Cumulative Bill: ₹$totalCost'),
              subtitle: Text('Status: $status
Slot: $selectedSlot'),
            ),
          ),
          Wrap(
            spacing: 8,
            children: ['Pending', 'Confirmed', 'Solved']
                .map((value) => ElevatedButton(onPressed: () => setState(() => status = value), child: Text(value)))
                .toList(),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: const Text('Final Orders'),
              subtitle: Text(selectedServices.isEmpty ? 'No services selected' : selectedServices.join(', ')),
            ),
          )
        ],
      ),
    );
  }
}

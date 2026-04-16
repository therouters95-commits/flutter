
import 'package:flutter/material.dart';

void main() => runApp(const WasteManagementApp());

class WasteManagementApp extends StatelessWidget {
  const WasteManagementApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const WasteManagementPage());
  }
}

class WasteManagementPage extends StatefulWidget {
  const WasteManagementPage({super.key});
  @override
  State<WasteManagementPage> createState() => _WasteManagementPageState();
}

class _WasteManagementPageState extends State<WasteManagementPage> {
  String role = 'Resident';
  final List<String> complaints = [];
  final TextEditingController complaintController = TextEditingController();
  double duePayment = 350;
  String assignedDate = '22 April 2026';
  String specialDrive = 'E-waste special drive on Sunday';
  bool driverDelayed = true;

  @override
  void dispose() {
    complaintController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Corporate Waste Management System')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            value: role,
            decoration: const InputDecoration(labelText: 'Role', border: OutlineInputBorder()),
            items: ['Admin', 'Supervisor', 'Driver', 'Resident']
                .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                .toList(),
            onChanged: (value) => setState(() => role = value ?? 'Resident'),
          ),
          const SizedBox(height: 12),
          Card(child: ListTile(title: const Text('Supervisor Assignment'), subtitle: Text('Zone pickup date assigned: $assignedDate'))),
          Card(child: ListTile(title: const Text('Driver Delay Alert'), subtitle: Text(driverDelayed ? 'Pickup delayed by 30 minutes' : 'No delays today'))),
          Card(child: ListTile(title: const Text('Special Drive Update'), subtitle: Text(specialDrive))),
          Card(
            child: ListTile(
              title: Text('Due Payment: ₹${duePayment.toStringAsFixed(0)}'),
              trailing: ElevatedButton(onPressed: () => setState(() => duePayment = 0), child: const Text('Pay')),
            ),
          ),
          const SizedBox(height: 12),
          TextField(controller: complaintController, decoration: const InputDecoration(labelText: 'Post Complaint', border: OutlineInputBorder())),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              if (complaintController.text.trim().isNotEmpty) {
                setState(() {
                  complaints.add(complaintController.text.trim());
                  complaintController.clear();
                });
              }
            },
            child: const Text('Submit Complaint'),
          ),
          const SizedBox(height: 12),
          ...complaints.map((item) => ListTile(leading: const Icon(Icons.report_problem), title: Text(item))),
        ],
      ),
    );
  }
}

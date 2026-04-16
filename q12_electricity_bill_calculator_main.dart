
import 'package:flutter/material.dart';

void main() => runApp(const ElectricityBillApp());

class ElectricityBillApp extends StatelessWidget {
  const ElectricityBillApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: const ElectricityBillPage());
  }
}

class ElectricityBillPage extends StatefulWidget {
  const ElectricityBillPage({super.key});
  @override
  State<ElectricityBillPage> createState() => _ElectricityBillPageState();
}

class _ElectricityBillPageState extends State<ElectricityBillPage> {
  String appliance = 'Fan';
  double power = 75;
  double usageHours = 6;
  double days = 30;
  double costPerUnit = 8;

  double get energyUsed => (power * usageHours * days) / 1000;
  double get monthlyBill => energyUsed * costPerUnit;
  double get yearlyProjection => monthlyBill * 12;

  Color get usageColor {
    if (energyUsed >= 300) return Colors.red;
    if (energyUsed >= 150) return Colors.orange;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Electricity Bill Calculator')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            value: appliance,
            decoration: const InputDecoration(labelText: 'Select Appliance', border: OutlineInputBorder()),
            items: ['Fan', 'Ac', 'Refrigerator', 'Washing Machine']
                .map((item) => DropdownMenuItem(value: item, child: Text(item)))
                .toList(),
            onChanged: (value) => setState(() => appliance = value ?? 'Fan'),
          ),
          const SizedBox(height: 12),
          Text('Power: ${power.toStringAsFixed(0)} W'),
          Slider(value: power, min: 50, max: 2500, onChanged: (v) => setState(() => power = v)),
          Text('Usage: ${usageHours.toStringAsFixed(1)} hrs'),
          Slider(value: usageHours, min: 1, max: 24, onChanged: (v) => setState(() => usageHours = v)),
          Text('Number of Days: ${days.toStringAsFixed(0)}'),
          Slider(value: days, min: 1, max: 31, onChanged: (v) => setState(() => days = v)),
          Text('Cost Per Unit: ₹${costPerUnit.toStringAsFixed(1)}'),
          Slider(value: costPerUnit, min: 1, max: 20, onChanged: (v) => setState(() => costPerUnit = v)),
          const SizedBox(height: 12),
          Container(height: 24, decoration: BoxDecoration(color: usageColor, borderRadius: BorderRadius.circular(8))),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: Text('Energy Used: ${energyUsed.toStringAsFixed(2)} kWh'),
              subtitle: Text('Monthly Bill: ₹${monthlyBill.toStringAsFixed(2)}
Yearly Projection: ₹${yearlyProjection.toStringAsFixed(2)}'),
            ),
          )
        ],
      ),
    );
  }
}

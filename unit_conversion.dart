import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: UnitConverter(),
    );
  }
}

class UnitConverter extends StatefulWidget {
  @override
  _UnitConverterState createState() => _UnitConverterState();
}

class _UnitConverterState extends State<UnitConverter> {
  TextEditingController inputController = TextEditingController();

  String fromUnit = "meter";
  String toUnit = "kilometer";
  double result = 0;

  List<String> units = [
    "meter",
    "kilometer",
    "centimeter",
    "kilogram",
    "gram"
  ];

  void convert() {
    double input = double.tryParse(inputController.text) ?? 0;

    setState(() {
      // Length conversions
      if (fromUnit == "meter" && toUnit == "kilometer") {
        result = input / 1000;
      } else if (fromUnit == "kilometer" && toUnit == "meter") {
        result = input * 1000;
      } else if (fromUnit == "meter" && toUnit == "centimeter") {
        result = input * 100;
      } else if (fromUnit == "centimeter" && toUnit == "meter") {
        result = input / 100;
      }

      // Weight conversions
      else if (fromUnit == "kilogram" && toUnit == "gram") {
        result = input * 1000;
      } else if (fromUnit == "gram" && toUnit == "kilogram") {
        result = input / 1000;
      } else {
        result = input; // same unit
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Unit Converter"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Input Field
            TextField(
              controller: inputController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Value",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // From Dropdown
            DropdownButton<String>(
              value: fromUnit,
              isExpanded: true,
              onChanged: (value) {
                setState(() {
                  fromUnit = value!;
                });
              },
              items: units.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text("From: $unit"),
                );
              }).toList(),
            ),

            SizedBox(height: 10),

            // To Dropdown
            DropdownButton<String>(
              value: toUnit,
              isExpanded: true,
              onChanged: (value) {
                setState(() {
                  toUnit = value!;
                });
              },
              items: units.map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text("To: $unit"),
                );
              }).toList(),
            ),

            SizedBox(height: 20),

            // Button
            ElevatedButton(
              onPressed: convert,
              child: Text("Convert"),
            ),

            SizedBox(height: 20),

            // Result
            Text(
              "Result: $result $toUnit",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
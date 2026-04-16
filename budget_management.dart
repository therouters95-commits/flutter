import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BudgetPage(),
    );
  }
}

class BudgetPage extends StatefulWidget {
  @override
  _BudgetPageState createState() => _BudgetPageState();
}

class _BudgetPageState extends State<BudgetPage> {
  TextEditingController incomeController = TextEditingController();
  TextEditingController expenseController = TextEditingController();
  TextEditingController goalController = TextEditingController();

  double savings = 0;
  double progress = 0;

  // Calculate Budget
  void calculateBudget() {
    double income = double.tryParse(incomeController.text) ?? 0;
    double expense = double.tryParse(expenseController.text) ?? 0;
    double goal = double.tryParse(goalController.text) ?? 0;

    setState(() {
      savings = income - expense;

      if (goal > 0) {
        progress = (savings / goal) * 100;
      } else {
        progress = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Budget Manager"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Income
            TextField(
              controller: incomeController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Income",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // Expenses
            TextField(
              controller: expenseController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Expenses",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            // Savings Goal
            TextField(
              controller: goalController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Savings Goal",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // Button
            ElevatedButton(
              onPressed: calculateBudget,
              child: Text("Calculate"),
            ),

            SizedBox(height: 20),

            // Results
            Text(
              "Available Savings: ₹${savings.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "Goal Progress: ${progress.toStringAsFixed(1)}%",
              style: TextStyle(fontSize: 18),
            ),

            SizedBox(height: 20),

            // Progress Bar
            LinearProgressIndicator(
              value: progress > 100 ? 1 : progress / 100,
              minHeight: 10,
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ExpensePage(),
    );
  }
}

class ExpensePage extends StatefulWidget {
  @override
  _ExpensePageState createState() => _ExpensePageState();
}

class _ExpensePageState extends State<ExpensePage> {
  List<Map<String, String>> expenses = [];

  TextEditingController titleController = TextEditingController();
  TextEditingController amountController = TextEditingController();

  // Add Expense
  void addExpense() {
    String title = titleController.text;
    String amount = amountController.text;

    if (title.isEmpty || amount.isEmpty) return;

    setState(() {
      expenses.add({
        "title": title,
        "amount": amount,
      });
    });

    titleController.clear();
    amountController.clear();
  }

  // Delete Expense
  void deleteExpense(int index) {
    setState(() {
      expenses.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Expense Manager"),
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Input Section
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                TextField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: "Expense Title",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),

                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Amount",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),

                ElevatedButton(
                  onPressed: addExpense,
                  child: Text("Add Expense"),
                ),
              ],
            ),
          ),

          // Expense List
          Expanded(
            child: ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(expenses[index]["title"]!),
                    subtitle: Text("₹ ${expenses[index]["amount"]}"),
                    trailing: IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () => deleteExpense(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
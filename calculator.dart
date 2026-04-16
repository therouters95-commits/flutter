import 'package:flutter/material.dart';

void main() => runApp(const Calculator());

class Calculator extends StatefulWidget {
  const Calculator({Key? key}) : super(key: key);

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {

  String input = '', value = '', resultFinal = '';
  int value1 = 0, value2 = 0, result = 0, operator = 0, activity = 0;
  int pressEqual = 0, pressKey = 0;
  double dresult = 0;

  // 🔹 BUTTON LAYOUT (reduce code repetition)
  final List<List<String>> buttons = [
    ['1', '2', '3', '+'],
    ['4', '5', '6', '-'],
    ['7', '8', '9', '×'],
    ['0', 'C', '=', '÷'],
  ];

  void resetAll() {
    input = value = resultFinal = '';
    value1 = value2 = operator = pressEqual = pressKey = activity = 0;
  }

  void handlePress(String text) {
    setState(() {
      if ("0123456789".contains(text)) {
        if (input.length == 16 || pressEqual == 1) resetAll();
        pressKey = 1;
        input += text;
        value += text;
      }
      else if (text == 'C') {
        resetAll();
      }
      else if (text == '=') {
        pressEqual = 1;
        value2 = int.parse(value);

        switch (activity) {
          case 1: result = value1 + value2; break;
          case 2: result = value1 - value2; break;
          case 3: result = value1 * value2; break;
          case 4:
            if (value2 == 0) {
              resultFinal = "= Infinity";
              return;
            }
            dresult = value1 / value2;
            resultFinal = "=" + dresult.toStringAsFixed(2);
            return;
        }
        resultFinal = "=" + result.toString();
      }
      else {
        if (pressKey == 1 && operator == 0) {
          value1 = int.parse(value);
          operator = 1;
          value = '';

          input += text;

          if (text == '+') activity = 1;
          if (text == '-') activity = 2;
          if (text == '×') activity = 3;
          if (text == '÷') activity = 4;
        }
      }
    });
  }

  // 🔹 SINGLE BUTTON BUILDER
  Widget buildButton(String text) {
    bool isOperator = ['+', '-', '×', '÷', '='].contains(text);

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: InkWell(
          onTap: () => handlePress(text),
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: text == 'C'
                  ? Colors.redAccent
                  : isOperator
                  ? Colors.orange
                  : Colors.orange.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              text,
              style: const TextStyle(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,

        body: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [

            // 🔹 DISPLAY
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(16),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(input,
                        style: const TextStyle(
                            fontSize: 32, color: Colors.black54)),
                    Text(resultFinal,
                        style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),

            // 🔹 BUTTON GRID (auto generated)
            ...buttons.map((row) {
              return Expanded(
                child: Row(
                  children: row.map((btn) => buildButton(btn)).toList(),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String display = "0";
  double num1 = 0;
  String operator = "";

  void onPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "0";
        num1 = 0;
        operator = "";
      } else if (value == "+" || value == "-" || value == "*" || value == "/") {
        num1 = double.parse(display);
        operator = value;
        display = "0";
      } else if (value == "=") {
        double num2 = double.parse(display);

        if (operator == "+") display = (num1 + num2).toString();
        if (operator == "-") display = (num1 - num2).toString();
        if (operator == "*") display = (num1 * num2).toString();
        if (operator == "/") {
          display = num2 != 0 ? (num1 / num2).toString() : "Error";
        }
      } else {
        display = display == "0" ? value : display + value;
      }
    });
  }

  Widget btn(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: ElevatedButton(
          onPressed: () => onPressed(text),
          child: Text(text, style: const TextStyle(fontSize: 24)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(20),
              child: Text(display, style: const TextStyle(fontSize: 36)),
            ),
          ),
          Column(
            children: [
              Row(children: [btn("7"), btn("8"), btn("9"), btn("/")]),
              Row(children: [btn("4"), btn("5"), btn("6"), btn("*")]),
              Row(children: [btn("1"), btn("2"), btn("3"), btn("-")]),
              Row(children: [btn("C"), btn("0"), btn("="), btn("+")]),
            ],
          ),
        ],
      ),
    );
  }
}
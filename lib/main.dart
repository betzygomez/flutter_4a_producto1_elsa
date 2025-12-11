import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String output = "0";
  String expression = ""; // muestra el número + operador mientras escribes el segundo
  String operand = "";
  double num1 = 0;
  double num2 = 0;

  // formatea dobles: 5.0 -> "5", 5.25 -> "5.25"
  String _formatDouble(double d) {
    if (d % 1 == 0) return d.toInt().toString();
    return d.toString();
  }

  void buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == "CLEAR") {
        output = "0";
        expression = "";
        num1 = 0;
        num2 = 0;
        operand = "";
      } else if (buttonText == "+" ||
          buttonText == "-" ||
          buttonText == "*" ||
          buttonText == "/") {
        // Guardar primer número y mostrarlo junto al operador
        num1 = double.parse(output);
        operand = buttonText;
        expression = "${_formatDouble(num1)} $operand";
        output = "0"; // dejamos la pantalla lista para el segundo número
      } else if (buttonText == "=") {
        num2 = double.parse(output);
        double result = 0;
        switch (operand) {
          case "+":
            result = num1 + num2;
            break;
          case "-":
            result = num1 - num2;
            break;
          case "*":
            result = num1 * num2;
            break;
          case "/":
            result = num1 / num2;
            break;
          default:
            result = num2;
        }
        output = _formatDouble(result);
        expression = ""; // borramos la expresión al mostrar resultado
        operand = "";
        num1 = 0;
        num2 = 0;
      } else {
        // número o punto
        if (output == "0" && buttonText != ".") {
          output = buttonText;
        } else {
          // evitar múltiples puntos
          if (buttonText == "." && output.contains(".")) {
            // no hacer nada
          } else {
            output += buttonText;
          }
        }
      }
    });
  }

  Widget buildButton(String text) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () => buttonPressed(text),
          child: Text(text, style: const TextStyle(fontSize: 22)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculadora")),
      body: Column(
        children: [
          const SizedBox(height: 12),
          // expresión (número1 y operador) — se ve pequeña arriba
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            alignment: Alignment.centerRight,
            child: Text(
              expression,
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
          ),

          // pantalla principal (resultado / entrada)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            alignment: Alignment.centerRight,
            child: Text(
              output,
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
          ),

          const Divider(),

          // botones
          Expanded(
            child: Column(
              children: [
                Row(children: [buildButton("7"), buildButton("8"), buildButton("9"), buildButton("/")]),
                Row(children: [buildButton("4"), buildButton("5"), buildButton("6"), buildButton("*")]),
                Row(children: [buildButton("1"), buildButton("2"), buildButton("3"), buildButton("-")]),
                Row(children: [buildButton("0"), buildButton("."), buildButton("="), buildButton("+")]),
                const SizedBox(height: 12),
                Row(children: [buildButton("CLEAR")]),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

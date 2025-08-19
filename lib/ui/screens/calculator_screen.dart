import 'package:flutter/material.dart';
import 'package:vibration/vibration.dart';
import '../../logic/calculator_logic.dart';
import '../../models/calculator_state.dart';
import '../widgets/calculator_button.dart';
import '../widgets/calculator_display.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  CalculatorState _currentState = const CalculatorState();
  final _logic = CalculatorLogic();

  void _onButtonPressed(String text) async {
    // UI-specific logic like vibration stays in the UI layer
    if (await Vibration.hasVibrator() && text != "AC" && text != "⌫") {
      Vibration.vibrate(duration: 50);
    }

    setState(() {
      _currentState = _logic.processButtonPress(text, _currentState);
    });
  }

  Widget buildRow(List<String> texts) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: texts.map((text) {
        final isOperatorButton =
            !["0", "1", "2", "3", "4", "5", "6", "7", "8", "9", "."]
                .contains(text);
        final color = isOperatorButton ? Colors.red : Colors.blue;

        return CalculatorButton(
          text: text,
          textColor: color,
          onPressed: () => _onButtonPressed(text),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Calculator'),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CalculatorDisplay(state: _currentState),
          const Spacer(),
          buildRow(["AC", "⌫", "^", "%"]),
          buildRow(["7", "8", "9", "/"]),
          buildRow(["4", "5", "6", "*"]),
          buildRow(["1", "2", "3", "-"]),
          buildRow(["0", ".", "+", "="]),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../../models/calculator_state.dart';

class CalculatorDisplay extends StatelessWidget {
  final CalculatorState state;

  const CalculatorDisplay({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final Y = MediaQuery.of(context).size.height;
    final X = MediaQuery.of(context).size.width;
    
    return Container(
      height: Y * 0.25,
      width: X,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      alignment: Alignment.bottomRight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              state.displayExpression,
              style: const TextStyle(
                fontSize: 30,
                color: Color.fromARGB(221, 96, 81, 81),
              ),
            ),
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              state.result,
              style: const TextStyle(
                fontSize: 48,
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            height: 2,
            color: Colors.grey[300],
            margin: const EdgeInsets.only(top: 10),
          ),
        ],
      ),
    );
  }
}
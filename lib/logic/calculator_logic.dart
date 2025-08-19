import 'dart:math';
import '../models/calculator_state.dart';

class CalculatorLogic {
  CalculatorState processButtonPress(String text, CalculatorState currentState) {
    String first = currentState.firstOperand;
    String second = currentState.secondOperand;
    String op = currentState.operator;
    String res = currentState.result;

    bool isSecond = op.isNotEmpty;

    if (res.isNotEmpty) { 
      res = "";
      second = "";
      op = "";
      isSecond = false;
    }
    
    // Handle special buttons
    if (text == "AC") {
      return const CalculatorState(); 
    } else if (text == "⌫") {
      return _handleBackspace(first, second, op, isSecond);
    } else if (text == "=") {
      return _handleEquals(first, second, op);
    } else if (["+", "-", "*", "/", "^", "%"].contains(text)) {
      if (first.isEmpty) return currentState; 
      return currentState.copyWith(operator: text);
    } else { 
      return _handleNumberInput(text, first, second, isSecond, currentState);
    }
  }

  CalculatorState _handleNumberInput(String text, String first, String second, bool isSecond, dynamic currentState) {
    if (text == ".") {
      if (!isSecond && first.contains(".")) return CalculatorState(firstOperand: first, secondOperand: second, operator: isSecond ? currentState.operator : '');
      if (isSecond && second.contains(".")) return CalculatorState(firstOperand: first, secondOperand: second, operator: isSecond ? currentState.operator : '');
      if (!isSecond && first.isEmpty) first = '0';
      if (isSecond && second.isEmpty) second = '0';
    }
    if (!isSecond) {
      return CalculatorState(firstOperand: first + text);
    } else {
      return CalculatorState(firstOperand: first, secondOperand: second + text, operator: currentState.operator);
    }
  }

  CalculatorState _handleBackspace(String first, String second, String op, bool isSecond) {
    if (!isSecond && first.isNotEmpty) {
      first = first.substring(0, first.length - 1);
    } else if (isSecond && second.isNotEmpty) {
      second = second.substring(0, second.length - 1);
    } else if (isSecond && second.isEmpty) {
      op = "";
    }
    return CalculatorState(firstOperand: first, secondOperand: second, operator: op);
  }

  CalculatorState _handleEquals(String first, String second, String op) {
    if (first.isNotEmpty && second.isNotEmpty && op.isNotEmpty) {
      double num1 = double.tryParse(first) ?? 0;
      double num2 = double.tryParse(second) ?? 0;
      double calculationResult = 0;

      switch (op) {
        case "+": calculationResult = num1 + num2; break;
        case "-": calculationResult = num1 - num2; break;
        case "*": calculationResult = num1 * num2; break;
        case "/":
          if (num2 != 0) {
            calculationResult = num1 / num2;
          } else {
            return const CalculatorState(result: "Error");
          }
          break;
        case "%": calculationResult = num1 % num2; break;
        case "^": calculationResult = pow(num1, num2).toDouble(); break;
      }
      
      String finalResult;
      if (calculationResult.toString().endsWith(".0")) {
        finalResult = calculationResult.toInt().toString();
      } else {
        finalResult = calculationResult.toStringAsFixed(2);
      }
      
      return CalculatorState(result: finalResult);
    }
    
    return CalculatorState(firstOperand: first, secondOperand: second, operator: op);
  }
}
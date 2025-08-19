// lib/models/calculator_state.dart

class CalculatorState {
  final String firstOperand;
  final String operator;
  final String secondOperand;
  final String result;

  const CalculatorState({
    this.firstOperand = "",
    this.operator = "",
    this.secondOperand = "",
    this.result = "",
  });

  /// A computed property to get the full expression for display.
  String get displayExpression {
    if (result.isNotEmpty) return ''; // Don't show expression if result is final
    return '$firstOperand$operator$secondOperand';
  }
  
  /// Creates a copy of the current state with updated values.
  /// This is useful for maintaining an immutable state.
  CalculatorState copyWith({
    String? firstOperand,
    String? operator,
    String? secondOperand,
    String? result,
  }) {
    return CalculatorState(
      firstOperand: firstOperand ?? this.firstOperand,
      operator: operator ?? this.operator,
      secondOperand: secondOperand ?? this.secondOperand,
      result: result ?? this.result,
    );
  }
}
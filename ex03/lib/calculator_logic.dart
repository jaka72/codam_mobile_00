import 'package:math_expressions/math_expressions.dart';

class ExprAndResult {
  final String expression;
  final String result;
  ExprAndResult(this.expression, this.result);
}


ExprAndResult handleButtonPress(String value, String expression, String result) {
  if (value == "AC") {
    return ExprAndResult("", "0");
  } else if (value == "C") {
    if (expression.isNotEmpty) {
      return ExprAndResult(expression.substring(0, expression.length - 1), result);
    } else { // Do nothing if expression is already empty.
      return ExprAndResult(expression, result);
    }
  } else if (value == "=") {
    return ExprAndResult(expression, calculateExpression(expression));
  } else {    // Append the button value to the current expression 
    return ExprAndResult(expression + value, result);
  }
}


String calculateExpression(String expression) {
  try {
    final expString = expression.replaceAll('x', '*'); // Must replace 'x' with '*' for math_expressions to work
    final grammarParser = GrammarParser();
    final expr = grammarParser.parse(expString);
    ContextModel contextModel = ContextModel();
    double result = expr.evaluate(EvaluationType.REAL, contextModel);
    return result.toString();
  } catch (e) {
    return "Error!!!";
  }
}

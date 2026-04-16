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
    } else {
      return ExprAndResult(expression, result);
    }
  } else if (value == "=") {
    return ExprAndResult(expression, calculateExpression(expression));
  } else {
    return ExprAndResult(expression + value, result);
  }
}


String calculateExpression(String expression) {
  try {
    final expStr = expression.replaceAll('x', '*');
    final grammarParser = GrammarParser();
    final exp = grammarParser.parse(expStr);
    ContextModel contextModel = ContextModel();
    double eval = exp.evaluate(EvaluationType.REAL, contextModel);
    return eval.toString();
  } catch (e) {
    return "Error";
  }
}

class CalcState {
  final String expression;
  final String result;
  CalcState(this.expression, this.result);
}

CalcState handleButtonPress(String value, String expression, String result) {
  if (value == "AC") {
    return CalcState("", "0");
  } else if (value == "C") {
    if (expression.isNotEmpty) {
      return CalcState(expression.substring(0, expression.length - 1), result);
    } else {
      return CalcState(expression, result);
    }
  } else if (value == "=") {
    return CalcState(expression, calculateExpression(expression));
  } else {
    return CalcState(expression + value, result);
  }
}
import 'package:math_expressions/math_expressions.dart';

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

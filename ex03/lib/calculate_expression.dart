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

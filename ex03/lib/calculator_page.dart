import 'package:flutter/material.dart';
import 'calculator_content.dart';
import 'calculator_logic.dart';


class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});
  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}


class _CalculatorPageState extends State<CalculatorPage> {
  
  // These variables hold the current expression and result displayed on the calculator.
  // The state object keeps track of these variables and updates the UI when they change.
  String expression = "";
  String result = "0";

  // Updates the expression and result based on the button pressed.
  // It also updates the widget TextFiels, even if this widget is not stateful and is defined in another file.
  void onButtonPressed(String value) {
    setState(() {
      // Returns the ExprAndResult object containing the updated expression and result.
      final changedState = handleButtonPress(value, expression, result);
      expression = changedState.expression;
      result = changedState.result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: OrientationBuilder(
        builder: (context, orientation) {
          final isVertical = orientation == Orientation.portrait;
          final calculatorContent = CalculatorContent(
            expression: expression,
            result: result,
            onButtonPressed: onButtonPressed,
          );
          if (isVertical) {
            return Column(
              children: [
                Expanded(child: calculatorContent),
              ],
            );
          } else {
            return Row(
              children: [
                Expanded(child: calculatorContent),
              ],
            );
          }
        },
      ),
    );
  }
}

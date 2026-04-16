import 'package:flutter/material.dart';
import 'buttons.dart';
import 'textfields.dart';

class CalculatorContent extends StatelessWidget {
  final String expression;
  final String result;
  final void Function(String) onButtonPressed;
  
  const CalculatorContent({super.key,
                          required this.expression,
                          required this.result,
                          required this.onButtonPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Textfields(expression: expression, result: result),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double buttonWidth = constraints.maxWidth / 5;
              final double buttonHeight = constraints.maxHeight / 4;
              return GridView.count(
                crossAxisCount: 5,
                childAspectRatio: buttonWidth / buttonHeight,
                // crossAxisSpacing: 0,
                // mainAxisSpacing: 0,
                // padding: EdgeInsets.zero,
                children: drawButtons(onButtonPressed),
              );
            },
          ),
        ),
      ],
    );
  }
}
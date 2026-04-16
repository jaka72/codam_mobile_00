import 'package:flutter/material.dart';
import 'calculate_expression.dart';
import 'calculator_content.dart';

void main() {
	runApp(const MyApp());
}


class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return const MaterialApp(
			debugShowCheckedModeBanner: false,
			home: CalculatorPage(),
		);
	}
}



class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});
  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}


class _CalculatorPageState extends State<CalculatorPage> {
  String expression = "";
  String result = "0";

  CalcState handleButtonPress(String value, String expression, String result) {
  // ...pure logic, returns new expression/result...
      String expression = "";
      String result = "0";

      void onButtonPressed(String value) {
        setState(() {
          final calcState = handleButtonPress(value, expression, result);
          expression = calcState.expression;
          result = calcState.result;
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
            onButtonPressed: onButtonPressed,

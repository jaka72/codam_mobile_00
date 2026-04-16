import 'package:flutter/material.dart';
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


class CalculatorPage extends StatelessWidget {
  const CalculatorPage({super.key});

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
            if (isVertical) {
              return Column(
                children: const [
                  Expanded(child: CalculatorContent()),
                ],
              );
            } else {
              return Row(
                children: const [
                  Expanded(child: CalculatorContent()),
                ],
              );
            }
        },
      ),
    );
  }
}

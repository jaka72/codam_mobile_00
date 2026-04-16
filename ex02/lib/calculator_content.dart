import 'package:flutter/material.dart';
import 'buttons.dart';
import 'textfields.dart';

class CalculatorContent extends StatelessWidget {
  const CalculatorContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Textfields(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final double itemWidth = constraints.maxWidth / 5;
              final double itemHeight = constraints.maxHeight / 4;
              return GridView.count(
                crossAxisCount: 5,
                childAspectRatio: itemWidth / itemHeight,
                crossAxisSpacing: 0,
                mainAxisSpacing: 0,
                padding: EdgeInsets.zero,
                children: drawButtons(),
              );
            },
          ),
        ),
      ],
    );
  }
}
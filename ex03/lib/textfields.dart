import 'package:flutter/material.dart';
// import 'buttons.dart';

class Textfields extends StatelessWidget {
  final String expression;
  final String result;
  const Textfields({super.key, required this.expression, required this.result});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: TextEditingController(text: expression),
          textAlign: TextAlign.right,
          readOnly: true,
        ),
        TextField(
          controller: TextEditingController(text: result),
          textAlign: TextAlign.right,
          readOnly: true,
        ),
      ],
    );
  }
}
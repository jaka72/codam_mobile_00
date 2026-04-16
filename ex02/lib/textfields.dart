import 'package:flutter/material.dart';
// import 'buttons.dart';

class Textfields extends StatelessWidget {
  const Textfields({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: TextEditingController(text: '0'),
          textAlign: TextAlign.right,
        ),
        TextField(
          controller: TextEditingController(text: '0'),
          textAlign: TextAlign.right,
        ),
      ],
    );
  }
}
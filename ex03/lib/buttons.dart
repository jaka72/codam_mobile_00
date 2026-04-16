import 'package:flutter/material.dart';


final List<String> buttons = [
  '7', '8', '9', 'C', 'AC',
  '4', '5', '6', '+', '-',
  '1', '2', '3', 'x', '/',
  '0', '.', '00', '='
];


List<Widget> drawButtons(void Function(String) onButtonPressed) {
  return buttons.map((i) {
    return ElevatedButton(
      onPressed: () => onButtonPressed(i),
      style: ElevatedButton.styleFrom(
        shape: const CircleBorder(),
      ),
      child: Text(i),
    );
  }).toList();
}

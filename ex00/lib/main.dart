import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}


// Can we do it without a extends StatelessWidget? No, in Flutter, all widgets must extend either StatelessWidget or StatefulWidget (or another widget class) to be part of the widget tree.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(           // Use MaterialApp widget for basic app structure
      home: BasicScreen(),
      debugShowCheckedModeBanner: false, // Hide the debug banner
    );
  }
}


class BasicScreen extends StatelessWidget {
  const BasicScreen({super.key});

  void _handleButtonPress() {
    debugPrint('Button pressed');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min, // Center items in column vertically
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),
              color: const Color.fromARGB(255, 201, 217, 230),
              child: const Text('A simple text'),
            ),
            ElevatedButton(
              onPressed: _handleButtonPress,
              child: const Text('Click me'),
            ),
          ],
        ),
      ),
    );
  }
}


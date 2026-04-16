// Import Flutter's Material Design widgets (Text, Button, Scaffold, etc.).
import 'package:flutter/material.dart';

// App entry point: this function runs first when the app starts.
void main() {
  // Start the Flutter app by showing MyApp as the root widget.
  runApp(const MyApp());
}

// Root widget of the app.
// `extends StatelessWidget` means this class IS a widget with fixed data (no changing state inside it).
// If data must change over time, you usually use `StatefulWidget` instead.
class MyApp extends StatelessWidget {
  // `const` constructor: Flutter can reuse this object when nothing changes (small performance win).
  // `{super.key}` forwards the optional `key` to the parent Widget class.
  // Key is not always required, but adding this is standard good practice for widgets.
  const MyApp({super.key});

  // build() describes what this widget should display on screen.
  // `@override` means: this method already exists in the parent class, and we replace it here.
  // Flutter expects every widget to provide this `build` method.
  @override
  Widget build(BuildContext context) {
    // `BuildContext` gives Flutter location info in the widget tree
    // (used for theme, navigator, inherited widgets, etc.).
    // MaterialApp provides app-level setup (navigation, theme, etc.).
    // `return` sends this widget tree back to Flutter so it can draw it on screen.
    // `MaterialApp` is a ready-made top-level app widget from Flutter's Material library.
    // Yes, you can use something else (for example `CupertinoApp` for iOS style,
    // or `WidgetsApp` for lower-level custom setup).
    return const MaterialApp(
      // First screen shown when the app opens.
      home: BasicDisplayScreen(),
      // Hide the red "DEBUG" banner in the top-right corner.
      debugShowCheckedModeBanner: false,
    );
  }
}

// Simple screen widget that shows text and a button.
class BasicDisplayScreen extends StatelessWidget {
  // Constant constructor for this screen.
  const BasicDisplayScreen({super.key});

  // Method called when the button is pressed.
  void _handleButtonPress() {
    // Print a message to the debug console (visible in terminal/output).
    debugPrint('Button pressed');
  }

  // Builds the UI for this screen.
  @override
  Widget build(BuildContext context) {
    // Scaffold gives a basic page structure (body, app bar, etc.).
    return Scaffold(
      body: Center(
        // Column arranges children widgets vertically.
        child: Column(
          // Keep the column only as tall as its children (not full height).
          mainAxisSize: MainAxisSize.min,
          children: [
            // First text line.
            const Text('A simple text'),
            // Second text line.
            const Text('B simple text'),
            // Adds empty vertical space of 60 pixels.
            const SizedBox(height: 60),
            // Material Design button.
            ElevatedButton(
              // Callback function to run when the button is tapped.
              onPressed: _handleButtonPress,
              // Label shown inside the button.
              child: const Text('Click me'),
            ),
          ],
        ),
      ),
    );
  }
}
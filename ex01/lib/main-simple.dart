import 'package:flutter/material.dart';


void main() {
	runApp(const MyApp());
}


// Create a custom class/widget - it will be our top widget
// The 'extends' means that our cunstom widget is based on the built-in StatelessWidget
// StatelessWidget' means this class IS a widget with fixed data (no changing state inside it).
class MyApp extends StatelessWidget {

	// The constructor of this widget.
	// `const` means this widget can be reused when nothing changes (small performance win).
	// `{super.key}` forwards the optional `key` to the parent Widget class. Key is not always required, but adding this is standard good practice for widgets.
	// A key is an identifier for widgets, used by Flutter to track and optimize widget updates. Not needed for this simple app, but good practice to include.
	const MyApp({super.key});

	// @override means: this method already exists in the parent class, and we replace it here. Flutter expects every widget to provide this build method.
	// The arg BuildContext context gives Flutter location info in the widget tree (used for theme, navigator, inherited widgets, etc.).
	// The build() returns a widget (or more nested widgets, a tree) that describe what this widget should display on screen. Flutter calls this method when it needs to render the widget. 
	@override
	Widget build(BuildContext context) {
		return MaterialApp( // MaterialApp is ready-made top container/widget, provides all necessary setup (navigation, theme, etc.).
			title: 'My first app',
			theme: ThemeData(
				brightness: Brightness.light,
				primaryColor: const Color.fromARGB(255, 20, 175, 82),
			),
			home: const HomePage(),
		);
	}
}



class HomePage extends StatelessWidget {
	const HomePage({super.key});

	void _handleButtonPress() {
		debugPrint("Button pressed");
	}


	void _handleButtonGoToSettings(BuildContext context) {
		Navigator.push(
		context,
		MaterialPageRoute(
			builder: (context) => const SettingsPage(),
		),
		);
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: Center(
				child: Column(
					mainAxisSize: MainAxisSize.min,
					children: [
						const Text('A simple text'),
						ElevatedButton(
							onPressed: _handleButtonPress,
							child: const Text('Click me'),
						),
						ElevatedButton(
							onPressed: () => _handleButtonGoToSettings(context),
							child: const Text('Go to Settings'),
							),
					],
				),
			),
		);
	}
}


class SettingsPage extends StatelessWidget { 

	const SettingsPage({super.key});

	void _handleButtonPress() {
		debugPrint("Another button pressed");
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: Center(
				child: Column(
					mainAxisSize: MainAxisSize.min,
					children: [
						const Text('SETTINGS PAGE'),
						ElevatedButton(
							onPressed: _handleButtonPress,
							child: const Text('Another Click me'),
						),
						ElevatedButton(
							onPressed: () {
								Navigator.pop(context);
							},
							child: const Text('Go back'),
							),
					],
				),
			),
		);
	}
}
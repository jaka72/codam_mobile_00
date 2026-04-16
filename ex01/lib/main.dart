import 'package:flutter/material.dart';

void main() {
	runApp(const MyApp());
}

// Can MyApp be Stateless if MyPage is Stateful?
// Yes, MyApp can be a StatelessWidget even if it contains a StatefulWidget like MyPage. The state management of MyPage is handled internally, and MyApp does not need to manage any state itself.
class MyApp extends StatelessWidget {
	const MyApp({super.key});

	@override
	Widget build(BuildContext context) {
		return const MaterialApp(
			home: MyPage(),
			debugShowCheckedModeBanner: false,
		);
	}
}


// Creates a widget MyPage, on the basis of StatefullWidget.
//     It expects a method createState(). 
//     We must override this method, so it know which type of object it returns: 
//			State<T> where T is the type of our widget (MyPage).
// 		State<T> is a ready-made Flutter type that knows how to keep track the state of a widget.
//		It has a method setState() that we can call to update the state and trigger a 
//		rebuild of the widget.
// createState() returns an object of _MyPageState,
// 		which is a concrete State<MyPage> object.
// _MyPageState is not a widget; it is the State object
// 		connected to the widget MyPage.
// 		It does not need its own constructor here, because Dart provides
// 		a default constructor automatically.
class MyPage extends StatefulWidget {
	const MyPage({super.key});

	@override
	State<MyPage> createState() => _MyPageState();
}



// setState updates the state of the widget and triggers a rebuild. When we call setState, Flutter knows that it needs to call the build method again to update the UI with the new state. This is how we can create interactive widgets that respond to user input or other events by changing their appearance or behavior based on their state.
class _MyPageState extends State<MyPage> {

	bool showText = false;

	void _toggleText() {
		setState(() {
			showText = !showText;
		});
	}

	@override
	Widget build(BuildContext context) {

		return Scaffold(
			body: Center(
				child: Column(
					mainAxisSize: MainAxisSize.min,
					children: [
            Container(
              padding: const EdgeInsets.all(20),
              margin: const EdgeInsets.all(20),
              color: const Color.fromARGB(255, 170, 240, 161),
						  child: Text(showText ? "Hello World!" : "Initial text"),
            ),
						ElevatedButton(
							onPressed: _toggleText,
							child: const Text("Press me"),
						),
					],
				),
			),
		);
	}
}
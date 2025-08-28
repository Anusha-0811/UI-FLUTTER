import 'package:flutter/material.dart'; // Import Flutter material design library

// Root widget that manages custom navigation between FirstScreen and SecondScreen
class Exp4Page extends StatelessWidget {
  const Exp4Page({super.key}); // Constructor with optional key

  @override
  Widget build(BuildContext context) {
    // Navigator widget to handle in-app routing manually
    return Navigator(
      onGenerateRoute: (settings) {
        // Check the route name requested
        if (settings.name == '/second') {
          // If route is '/second', navigate to SecondScreen
          return MaterialPageRoute(builder: (_) => const SecondScreen());
        }
        // Default route is FirstScreen
        return MaterialPageRoute(builder: (_) => FirstScreen());
      },
    );
  }
}

// First screen shown by default
class FirstScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Centered ElevatedButton to navigate to SecondScreen
    return Center(
      child: ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, '/second'), // Navigates to '/second'
        child: const Text("Go to Second Screen"),
      ),
    );
  }
}

// Second screen that appears after pressing the button
class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key}); // Constructor with optional key

  @override
  Widget build(BuildContext context) {
    // Centered ElevatedButton to return to FirstScreen
    return Center(
      child: ElevatedButton(
        onPressed: () => Navigator.pop(context), // Pops current screen and goes back
        child: const Text("Back"), // Button label
      ),
    );
  }
}


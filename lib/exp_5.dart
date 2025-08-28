import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // For Provider-based state management

void main() {
  runApp(const MyApp()); // Entry point
}

// Root of the app
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'State Management Demo',
      home: const Exp5Page(), // Load the main page
      debugShowCheckedModeBanner: false,
    );
  }
}

// Main page that includes both stateful and provider examples
class Exp5Page extends StatelessWidget {
  const Exp5Page({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      // Provide CounterModel to all widgets below
      create: (_) => CounterModel(),
      child: Scaffold(
        appBar: AppBar(title: const Text("State Management Example")),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Center content vertically
              children: const [
                Text(
                  "StatefulWidget using setState():",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                StatefulCounter(), // Counter with internal state
                Divider(height: 40, thickness: 2),
                Text(
                  "StatelessWidget using Provider:",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 10),
                ConsumerCounter(), // Counter using Provider
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------
// Stateful counter using setState()
// ---------------------------------------------
class StatefulCounter extends StatefulWidget {
  const StatefulCounter({super.key});

  @override
  State<StatefulCounter> createState() => _StatefulCounterState();
}

class _StatefulCounterState extends State<StatefulCounter> {
  int count = 0; // Internal state variable

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Count: $count", style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () => setState(() => count++), // Update local state
          child: const Text("Increment"),
        ),
      ],
    );
  }
}

// ---------------------------------------------
// Provider model (shared state)
// ---------------------------------------------
class CounterModel extends ChangeNotifier {
  int count = 0; // Shared counter value

  void increment() {
    count++; // Increment value
    notifyListeners(); // Notify listeners to rebuild
  }
}

// ---------------------------------------------
// Consumer widget using Provider
// ---------------------------------------------
class ConsumerCounter extends StatelessWidget {
  const ConsumerCounter({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = context.watch<CounterModel>(); // Listen to changes

    return Column(
      children: [
        Text("Count: ${counter.count}", style: const TextStyle(fontSize: 18)),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: counter.increment, // Call method from model
          child: const Text("Increment"),
        ),
      ],
    );
  }
}

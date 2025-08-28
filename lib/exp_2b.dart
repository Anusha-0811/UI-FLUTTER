import 'package:flutter/material.dart'; // Importing Flutter's material design library

// Defining a stateless widget named Exp2bPage
class Exp2bPage extends StatelessWidget {
  const Exp2bPage({super.key}); // Constructor with optional key

  @override
  Widget build(BuildContext context) {
    // Building the UI using a Column to arrange elements vertically
    return Column(
      children: [
        // Simple text widget as a title for the Row example
        const Text("Row Example"),

        // Row widget: lays out icons horizontally
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, // Equal spacing between icons
          children: const [
            Icon(Icons.star, color: Colors.red),   // Red star icon
            Icon(Icons.star, color: Colors.green), // Green star icon
            Icon(Icons.star, color: Colors.blue),  // Blue star icon
          ],
        ),

        const SizedBox(height: 20), // Vertical spacing between sections

        // Text widget as a title for the Column example
        const Text("Column Example"),

        // Column widget: lays out text vertically
        Column(
          children: const [
            Text("Item 1"),
            Text("Item 2"),
            Text("Item 3"),
          ],
        ),

        const SizedBox(height: 20), // More vertical spacing

        // Text widget as a title for the Stack example
        const Text("Stack Example"),

        // Expanded widget to allow the Stack to take remaining available space
        Expanded(
          child: Stack(
            children: [
              // Bottom layer: full background container with blue color
              Container(color: const Color.fromARGB(255, 59, 144, 255)),

              // Middle layer: centered smaller container
              Align(
                alignment: Alignment.center,
                child: Container(
                  color: const Color.fromARGB(255, 54, 67, 244),
                  width: 100,
                  height: 100,
                ),
              ),

              // Top layer: star icon aligned to the bottom right
              const Align(
                alignment: Alignment.bottomRight,
                child: Icon(Icons.star, size: 50),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

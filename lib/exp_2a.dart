import 'package:flutter/material.dart'; // Importing Flutter material design package

// Defining a stateless widget named Exp2aPage
class Exp2aPage extends StatelessWidget {
  const Exp2aPage({super.key}); // Constructor with optional key for widget identification

  @override
  Widget build(BuildContext context) {
    // The build method describes the part of the user interface represented by this widget
    return Padding(
      padding: const EdgeInsets.all(16), // Adds padding of 16 pixels on all sides
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Aligns children to the start (left) horizontally
        children: [
          // A styled text widget
          const Text(
            "Hello Flutter!", // Displayed text
            style: TextStyle(
              fontSize: 24, // Text size
              fontWeight: FontWeight.bold, // Bold text
              color: Colors.blue, // Text color
            ),
          ),
          const SizedBox(height: 20), // Adds vertical spacing of 20 pixels

          // Loads an image from the internet
          Image.network(
            "https://cdn.shopaccino.com/igmguru/products/flutter-igmguru_1527424732_l.jpg?v=532",
            height: 150, // Sets image height
          ),
          const SizedBox(height: 20), // Adds vertical spacing

          // A container with background color and rounded corners
          Container(
            padding: const EdgeInsets.all(12), // Padding inside the container
            decoration: BoxDecoration(
              color: Colors.amber[200], // Light amber background color
              borderRadius: BorderRadius.circular(8), // Rounded corners with radius 8
            ),
            // Text inside the container
            child: const Text("This is inside a Container widget."),
          ),
        ],
      ),
    );
  }
}

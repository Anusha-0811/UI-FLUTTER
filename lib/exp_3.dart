import 'package:flutter/material.dart'; // Import Flutter material design package

// Stateless widget named Exp3Page
class Exp3Page extends StatelessWidget {
  const Exp3Page({super.key}); // Constructor with optional key

  @override
  Widget build(BuildContext context) {
    // Getting the size of the current screen (width & height)
    var size = MediaQuery.of(context).size;

    // Boolean to check if the screen is considered "large" (width > 600 pixels)
    bool isLarge = size.width > 600;

    // Center widget to center its child in the available space
    return Center(
      child: Container(
        padding: const EdgeInsets.all(20), // Padding inside the container
        color: isLarge
            // If screen is large, use light pink background
            ? const Color.fromARGB(255, 214, 165, 194)
            // If screen is small, use light blue background
            : Colors.blue[200],

        // Display different text depending on screen size
        child: Text(
          isLarge
              ? "Large Screen Layout (${size.width}px)" // Message for large screen
              : "Small Screen Layout (${size.width}px)", // Message for small screen
          style: const TextStyle(fontSize: 18), // Text styling
        ),
      ),
    );
  }
}


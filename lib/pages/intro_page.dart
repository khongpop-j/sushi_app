import 'package:flutter/material.dart';
import 'package:project_e/components/button.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 138, 60, 55),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            const SizedBox(height: 25),

            // Shop name
            const Text(
              "SUSHI MAN",
              style: TextStyle(
                fontSize: 12,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 25),

            // Icon
            Padding(
              padding: const EdgeInsets.all(50.0),
              child: Image.asset('lib/images_NoBG/3.png'),
            ),

            const SizedBox(height: 5),

            // Title
            const Text(
              "THE TASTE OF JAPANESE FOOD",
              style: TextStyle(
                fontSize: 12,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            // Subtitle
            Text(
              "THE TASTE OF JAPANESE FOOD",
              style: TextStyle(
                color: Colors.grey[300],
                height: 2,
              ),
            ),

            const SizedBox(height: 15),

            // Get started button
            MyButton(
              text: "Get Started",
            ),
          ],
        ),
      ),
    );
  }
}

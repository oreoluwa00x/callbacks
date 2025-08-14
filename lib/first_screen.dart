import 'package:flutter/material.dart';
import 'dart:math';
import 'second_screen.dart'; 

class FirstScreen extends StatefulWidget {
  const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  int red = 0;
  int green = 0;
  int blue = 0;

  Color color = Color.fromARGB(255, 100, 200, 50);
  Random random = Random();

  void changeColor() {
    setState(() {
      red = random.nextInt(256);
      green = random.nextInt(256);
      blue = random.nextInt(256);
      color = Color.fromARGB(255, red, green, blue);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Screen One")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Color Panel
          Container(
            width: double.infinity,
            height: 200,
            color: color,
          ),
          const SizedBox(height: 20),

          // Row for two buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: changeColor,
                child: const Text("Change Color"),
              ),
              const SizedBox(width: 20), // space between buttons
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => const SecondScreen()),
                  );
                },
                child: const Text("Go to Screen 2"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

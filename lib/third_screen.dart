import 'package:flutter/material.dart';

class ThirdScreen extends StatelessWidget {
  const ThirdScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Third Screen')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            Navigator.pop(context); // Back to Second Screen
          },
          child: Image.asset(
            'assets/images/flower.jpeg',
            width: 300,
            height: 300,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return const Text(
                'Image not found!',
                style: TextStyle(fontSize: 20, color: Colors.red),
              );
            },
          ),
        ),
      ),
    );
  }
}
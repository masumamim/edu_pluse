import 'package:flutter/material.dart';

class CgpaScreen extends StatelessWidget {
  const CgpaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CGPA"),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text(
          "Your CGPA: 3.75",
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

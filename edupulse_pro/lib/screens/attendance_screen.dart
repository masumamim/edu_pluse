import 'package:flutter/material.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildCard(
              "Algorithm",
              "90%",
              Colors.green,
            ),
            buildCard(
              "Physics",
              "75%",
              Colors.orange,
            ),
            buildCard(
              "Chemistry",
              "85%",
              Colors.blue,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
    String subject,
    String percent,
    Color color,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color,
          child: Text(
            percent,
            style: const TextStyle(
              color: Colors.white,
            ),
          ),
        ),
        title: Text(subject),
        subtitle: Text("Attendance: $percent"),
      ),
    );
  }
}

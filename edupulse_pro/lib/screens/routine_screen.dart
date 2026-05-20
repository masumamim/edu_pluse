import 'package:flutter/material.dart';

class RoutineScreen extends StatelessWidget {
  const RoutineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Routine"),
      ),
      body: ListView(
        padding: const EdgeInsets.all(15),
        children: const [
          Card(
            child: ListTile(
              leading: Icon(Icons.book),
              title: Text("Sunday"),
              subtitle: Text("Algorithm - 10 AM"),
            ),
          ),
          SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Icon(Icons.book),
              title: Text("Monday"),
              subtitle: Text("Physics - 12 PM"),
            ),
          ),
          SizedBox(height: 10),
          Card(
            child: ListTile(
              leading: Icon(Icons.book),
              title: Text("Tuesday"),
              subtitle: Text("Chemistry - 2 PM"),
            ),
          ),
        ],
      ),
    );
  }
}

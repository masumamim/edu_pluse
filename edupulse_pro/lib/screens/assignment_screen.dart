import 'package:flutter/material.dart';

class AssignmentScreen extends StatefulWidget {
  const AssignmentScreen({super.key});

  @override
  State<AssignmentScreen> createState() => _AssignmentScreenState();
}

class _AssignmentScreenState extends State<AssignmentScreen> {
  List<String> assignments = [];

  void addAssignment() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Add Assignment"),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Write assignment",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    assignments.add(
                      controller.text.trim(),
                    );
                  });
                }

                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignments"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addAssignment,
        child: const Icon(Icons.add),
      ),
      body: assignments.isEmpty
          ? const Center(
              child: Text("No Assignment"),
            )
          : ListView.builder(
              itemCount: assignments.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    leading: const Icon(
                      Icons.assignment,
                    ),
                    title: Text(
                      assignments[index],
                    ),
                  ),
                );
              },
            ),
    );
  }
}

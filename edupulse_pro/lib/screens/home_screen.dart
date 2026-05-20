import 'package:flutter/material.dart';

import 'notes_screen.dart';
import 'assignment_screen.dart';
import 'cgpa_screen.dart';
import 'profile_screen.dart';

import 'attendance_screen.dart';
import 'routine_screen.dart';
import 'todo_screen.dart';
import 'study_timer_screen.dart';
import 'expense_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.indigo,
        title: const Text(
          "EduPulse Pro",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome Back 👋",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Manage your study smartly",
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 25),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  buildCard(
                    context,
                    "Notes",
                    Icons.note_alt,
                    Colors.blue,
                    const NotesScreen(),
                  ),
                  buildCard(
                    context,
                    "Assignment",
                    Icons.assignment,
                    Colors.orange,
                    const AssignmentScreen(),
                  ),
                  buildCard(
                    context,
                    "CGPA",
                    Icons.calculate,
                    Colors.green,
                    const CgpaScreen(),
                  ),
                  buildCard(
                    context,
                    "Attendance",
                    Icons.bar_chart,
                    Colors.red,
                    const AttendanceScreen(),
                  ),
                  buildCard(
                    context,
                    "Routine",
                    Icons.calendar_month,
                    Colors.teal,
                    const RoutineScreen(),
                  ),
                  buildCard(
                    context,
                    "Todo",
                    Icons.check_circle,
                    Colors.pink,
                    const TodoScreen(),
                  ),
                  buildCard(
                    context,
                    "Timer",
                    Icons.timer,
                    Colors.deepPurple,
                    const StudyTimerScreen(),
                  ),
                  buildCard(
                    context,
                    "Expense",
                    Icons.account_balance_wallet,
                    Colors.brown,
                    const ExpenseScreen(),
                  ),
                  buildCard(
                    context,
                    "Profile",
                    Icons.person,
                    Colors.purple,
                    const ProfileScreen(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget screen,
  ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => screen,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              color.withOpacity(0.8),
              color,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 60,
              color: Colors.white,
            ),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

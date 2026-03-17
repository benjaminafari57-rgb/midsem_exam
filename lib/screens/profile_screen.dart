import 'package:flutter/material.dart';
import '../models/student.dart';
import 'task_list_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Part B (a): Create a mock student instance as per instructions
    final student = Student(
      name: "Afari Benjamin",
      studentId: "224CS02001290",
      programme: "BSc. Computer Science",
      level: 300,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profile'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo.shade100, Colors.white],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 100),
            Hero(
              tag: 'profile_avatar',
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.indigo.shade700,
                child: Text(
                  student.initial,
                  style: const TextStyle(fontSize: 48, color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Profile Information section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      _buildInfoRow(context, Icons.person, "Name", student.name),
                      const Divider(),
                      _buildInfoRow(context, Icons.badge, "Student ID", student.studentId),
                      const Divider(),
                      _buildInfoRow(context, Icons.book, "Programme", student.programme),
                      const Divider(),
                      _buildInfoRow(context, Icons.trending_up, "Level", "${student.level}"),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Navigation and Actions section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        // Part B (a): Edit Profile button (requirement: implement button but not functionality)
                      },
                      icon: const Icon(Icons.edit),
                      label: const Text('Edit Profile'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Part B (c): Navigate to TaskListScreen
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const TaskListScreen()),
                        );
                      },
                      icon: const Icon(Icons.list_alt),
                      label: const Text('View Tasks'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper widget to build the profile info rows
  Widget _buildInfoRow(BuildContext context, IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigo),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(
                value,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

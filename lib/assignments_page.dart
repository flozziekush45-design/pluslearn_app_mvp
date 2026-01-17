import 'package:flutter/material.dart';

class AssignmentsPage extends StatelessWidget {
  const AssignmentsPage({super.key});

  final List<Map<String, String>> assignments = const [
    {
      'title': 'Math Assignment 1',
      'subject': 'Mathematics',
      'due': 'Jan 20, 2026'
    },
    {
      'title': 'Physics Lab Report',
      'subject': 'Physics',
      'due': 'Jan 22, 2026'
    },
    {
      'title': 'Chemistry Quiz',
      'subject': 'Chemistry',
      'due': 'Jan 25, 2026'
    },
    {
      'title': 'History Essay',
      'subject': 'History',
      'due': 'Jan 28, 2026'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignments'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: assignments.length,
          itemBuilder: (context, index) {
            final assignment = assignments[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                title: Text(assignment['title']!),
                subtitle: Text(
                    '${assignment['subject']} • Due: ${assignment['due']}'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // TODO: Navigate to assignment details page
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

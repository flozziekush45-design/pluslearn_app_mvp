import 'package:flutter/material.dart';

class RemindersPage extends StatelessWidget {
  const RemindersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final reminders = [
      'Submit Math Assignment',
      'Biology CAT tomorrow',
      'Group meeting at 4:00 PM',
      'Pay semester fees',
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reminders'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.alarm),
              title: Text(reminders[index]),
            ),
          );
        },
      ),
    );
  }
}

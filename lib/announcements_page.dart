import 'package:flutter/material.dart';

class AnnouncementsPage extends StatelessWidget {
  const AnnouncementsPage({super.key});

  // Sample announcements data
  final List<Map<String, String>> announcements = const [
    {
      'title': 'School Closed',
      'description': 'Jan 25 due to public holiday',
    },
    {
      'title': 'New Library Timings',
      'description': '8 AM to 6 PM',
    },
    {
      'title': 'Exam Schedule',
      'description': 'End-of-semester exams start Feb 10',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Announcements'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final ann = announcements[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.announcement, color: Colors.deepPurple),
              title: Text(ann['title']!),
              subtitle: Text(ann['description']!),
            ),
          );
        },
      ),
    );
  }
}

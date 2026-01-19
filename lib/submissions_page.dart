import 'package:flutter/material.dart';

class SubmissionsPage extends StatelessWidget {
  const SubmissionsPage({super.key});

  final List<Map<String, String>> submissions = const [
    {
      'title': 'Assignment Submission',
      'description': 'Math Assignment 1',
      'date': 'Jan 20, 2026',
      'time': '10:42 AM',
      'reference': 'SUB-10234',
      'status': 'Submitted',
    },
    {
      'title': 'Assignment Submission',
      'description': 'Physics Lab Report',
      'date': 'Jan 18, 2026',
      'time': '6:05 PM',
      'reference': 'SUB-10577',
      'status': 'Submitted',
    },
    {
      'title': 'Project Upload',
      'description': 'Chemistry Group Project',
      'date': 'Jan 22, 2026',
      'time': '3:11 PM',
      'reference': 'SUB-10991',
      'status': 'Pending Review',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submissions'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: submissions.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final sub = submissions[index];

          return ListTile(
            leading: const Icon(Icons.upload_file, color: Colors.deepPurple),
            title: Text(
              sub['title']!,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(sub['description']!),
                const SizedBox(height: 4),
                Text(
                  '${sub['date']} • ${sub['time']}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
                const SizedBox(height: 4),
                Text(
                  'Ref: ${sub['reference']}',
                  style: TextStyle(color: Colors.grey[600], fontSize: 13),
                ),
              ],
            ),
            trailing: _statusChip(sub['status']!),
          );
        },
      ),
    );
  }

  Widget _statusChip(String status) {
    Color color;

    switch (status) {
      case 'Submitted':
        color = Colors.blue;
        break;
      case 'Reviewed':
        color = Colors.green;
        break;
      default:
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  // Sample messages data
  final List<Map<String, String>> messages = const [
    {
      'sender': 'Prof. Smith',
      'time': 'Today 9:00 AM',
      'message': 'Don’t forget to submit your Math Assignment by Jan 20.'
    },
    {
      'sender': 'Dr. Johnson',
      'time': 'Yesterday 3:00 PM',
      'message': 'Lab session postponed to Monday 10:00 AM.'
    },
    {
      'sender': 'Admin',
      'time': 'Jan 15 2:00 PM',
      'message': 'Your library dues are due by Jan 25.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          final message = messages[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              title: Text(
                message['sender']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(message['message']!),
                  const SizedBox(height: 4),
                  Text(
                    message['time']!,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
              leading: const CircleAvatar(
                backgroundColor: Colors.deepPurple,
                child: Icon(Icons.person, color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

class UpcomingClassesPage extends StatelessWidget {
  const UpcomingClassesPage({super.key});

  final List<Map<String, String>> classes = const [
    {
      'title': 'Mathematics 101',
      'day': 'Today',
      'time': '10:00 AM',
      'room': 'Room A1',
    },
    {
      'title': 'Physics 102',
      'day': 'Today',
      'time': '1:00 PM',
      'room': 'Room B2',
    },
    {
      'title': 'Chemistry 103',
      'day': 'Tomorrow',
      'time': '9:00 AM',
      'room': 'Room C3',
    },
    {
      'title': 'Biology 104',
      'day': 'Tomorrow',
      'time': '11:00 AM',
      'room': 'Room D4',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upcoming Classes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: classes.length,
        itemBuilder: (context, index) {
          final cls = classes[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.schedule, color: Colors.deepPurple),
              title: Text(cls['title']!),
              subtitle: Text('${cls['day']} • ${cls['time']} • ${cls['room']}'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // TODO: Open detailed class page if needed
              },
            ),
          );
        },
      ),
    );
  }
}

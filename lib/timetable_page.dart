import 'package:flutter/material.dart';

class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  // ================= SAMPLE TIMETABLE DATA =================
  final Map<String, List<Map<String, String>>> timetable = const {
    'Monday': [
      {
        'name': 'Mathematics',
        'code': 'MATH 101',
        'location': 'Room 201',
        'time': '8:00 AM - 10:00 AM',
      },
      {
        'name': 'Physics',
        'code': 'PHYS 102',
        'location': 'Lab 3',
        'time': '11:00 AM - 1:00 PM',
      },
    ],
    'Tuesday': [
      {
        'name': 'Chemistry',
        'code': 'CHEM 103',
        'location': 'Room 105',
        'time': '9:00 AM - 11:00 AM',
      },
      {
        'name': 'Biology',
        'code': 'BIO 104',
        'location': 'Room 210',
        'time': '2:00 PM - 4:00 PM',
      },
    ],
    'Wednesday': [
      {
        'name': 'Computer Science',
        'code': 'CS 101',
        'location': 'Lab 2',
        'time': '10:00 AM - 12:00 PM',
      },
    ],
    'Thursday': [
      {
        'name': 'English',
        'code': 'ENG 101',
        'location': 'Room 110',
        'time': '8:00 AM - 10:00 AM',
      },
      {
        'name': 'History',
        'code': 'HIST 102',
        'location': 'Room 305',
        'time': '1:00 PM - 3:00 PM',
      },
    ],
    'Friday': [
      {
        'name': 'Economics',
        'code': 'ECON 101',
        'location': 'Room 401',
        'time': '9:00 AM - 11:00 AM',
      },
    ],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weekly Timetable'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: timetable.entries.map((dayEntry) {
          final day = dayEntry.key;
          final classes = dayEntry.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== DAY TITLE =====
              Text(
                day,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 8),

              // ===== CLASSES =====
              ...classes.map((course) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  color: Colors.deepPurple[50],
                  child: ListTile(
                    leading: const Icon(
                      Icons.schedule,
                      color: Colors.deepPurple,
                    ),
                    title: Text(
                      course['name']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(course['code']!),
                        Text(course['location']!),
                        Text(
                          course['time']!,
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),

              const SizedBox(height: 20),
            ],
          );
        }).toList(),
      ),
    );
  }
}

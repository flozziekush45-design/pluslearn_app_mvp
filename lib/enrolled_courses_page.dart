import 'package:flutter/material.dart';

class EnrolledCoursesPage extends StatelessWidget {
  const EnrolledCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = [
      {
        'title': 'Mathematics 101',
        'code': 'MTH 101',
        'lecturer': 'Dr. Kone',
      },
      {
        'title': 'Physics 102',
        'code': 'PHY 102',
        'lecturer': 'Mr. Otieno',
      },
      {
        'title': 'Chemistry 103',
        'code': 'CHM 103',
        'lecturer': 'Dr. Achieng',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Enrolled Courses'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: courses.length,
        itemBuilder: (context, index) {
          final course = courses[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.book),
              title: Text(course['title']!),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(course['code']!),
                  const SizedBox(height: 4),
                  Text(
                    'Lecturer: ${course['lecturer']}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

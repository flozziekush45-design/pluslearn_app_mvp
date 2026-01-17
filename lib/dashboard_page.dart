import 'package:flutter/material.dart';
import 'assignments_page.dart';
import 'enrolled_courses_page.dart';
import 'reminders_page.dart';
import 'upcoming_classes_page.dart';
import 'announcements_page.dart';
import 'timetable_page.dart';
import 'receipts_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.studentName});

  final String studentName;

  final List<Map<String, String>> assignments = const [
    {'title': 'Math Assignment', 'subtitle': 'Due Jan 20'},
    {'title': 'Physics Lab', 'subtitle': 'Due Jan 22'},
    {'title': 'Chemistry Quiz', 'subtitle': 'Due Jan 25'},
  ];

  final List<Map<String, String>> upcomingClasses = const [
    {'title': 'Mathematics 101', 'subtitle': 'Today 10:00 AM'},
    {'title': 'Physics 102', 'subtitle': 'Today 1:00 PM'},
    {'title': 'Chemistry 103', 'subtitle': 'Tomorrow 9:00 AM'},
  ];

  final List<Map<String, String>> announcements = const [
    {'title': 'School Closed', 'subtitle': 'Jan 25 due to public holiday'},
    {'title': 'New Library Timings', 'subtitle': '8 AM to 6 PM'},
    {'title': 'Exam Schedule', 'subtitle': 'Exams start Feb 10'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(studentName),
              accountEmail: const Text('student@email.com'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.deepPurple),
              ),
              decoration: const BoxDecoration(color: Colors.deepPurple),
            ),

            _drawerItem(
              context,
              icon: Icons.book,
              label: 'Enrolled Courses',
              page: const EnrolledCoursesPage(),
            ),

            _drawerItem(
              context,
              icon: Icons.assignment,
              label: 'Assignments',
              page: const AssignmentsPage(),
            ),

            _drawerItem(
              context,
              icon: Icons.schedule,
              label: 'Timetable',
              page: const TimetablePage(),
            ),

            _drawerItem(
              context,
              icon: Icons.announcement,
              label: 'Announcements',
              page: const AnnouncementsPage(),
            ),

            _drawerItem(
              context,
              icon: Icons.receipt,
              label: 'Receipts',
              page: const ReceiptsPage(),
            ),

            _drawerItem(
              context,
              icon: Icons.notifications,
              label: 'My Reminders',
              page: const RemindersPage(),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              'Hi $studentName!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            SectionCard(title: 'Assignments', items: assignments),
            const SizedBox(height: 16),
            SectionCard(title: 'Upcoming Classes', items: upcomingClasses),
            const SizedBox(height: 16),
            SectionCard(title: 'Announcements', items: announcements),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Widget page,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}

class SectionCard extends StatelessWidget {
  const SectionCard({super.key, required this.title, required this.items});

  final String title;
  final List<Map<String, String>> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: items.map((item) {
              return Container(
                width: 200,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.deepPurple[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item['title']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(item['subtitle']!),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'assignments_page.dart';
import 'enrolled_courses_page.dart';
import 'reminders_page.dart';
import 'upcoming_classes_page.dart';
import 'announcements_page.dart';
import 'timetable_page.dart';
import 'receipts_page.dart';
import 'messages_page.dart'; // <-- New messages page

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
    {'title': 'New Library Timings', 'subtitle': '8 AM – 6 PM'},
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
            _drawerItem(context, Icons.book, 'Enrolled Courses', const EnrolledCoursesPage()),
            _drawerItem(context, Icons.assignment, 'Assignments', const AssignmentsPage()),
            _drawerItem(context, Icons.schedule, 'Timetable', const TimetablePage()),
            _drawerItem(context, Icons.announcement, 'Announcements', const AnnouncementsPage()),
            _drawerItem(context, Icons.message, 'Messages', const MessagesPage()), // <-- New drawer item
            _drawerItem(context, Icons.receipt, 'Receipts', const ReceiptsPage()),
            _drawerItem(context, Icons.notifications, 'My Reminders', const RemindersPage()),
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

            const SizedBox(height: 24),
            _sectionTitle('Assignments'),
            ...assignments.map(
              (a) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.assignment_outlined),
                title: Text(a['title']!),
                subtitle: Text(a['subtitle']!),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AssignmentsPage()),
                  );
                },
              ),
            ),

            const SizedBox(height: 24),
            _sectionTitle('Upcoming Classes'),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: upcomingClasses.map((c) {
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
                          c['title']!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(c['subtitle']!),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 24),
            _sectionTitle('Announcements'),
            ...announcements.map(
              (a) => ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.campaign_outlined),
                title: Text(a['title']!),
                subtitle: Text(a['subtitle']!),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context,
    IconData icon,
    String label,
    Widget page,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
      ),
    );
  }
}

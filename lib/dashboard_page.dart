import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.studentName});

  final String studentName;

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
              decoration: BoxDecoration(
                color: Colors.deepPurple,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text('Enrolled Courses'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Enrolled Courses page
              },
            ),
            ListTile(
              leading: const Icon(Icons.assignment),
              title: const Text('Assignments'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Assignments page
              },
            ),
            ListTile(
              leading: const Icon(Icons.schedule),
              title: const Text('Timetable'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Timetable page
              },
            ),
            ListTile(
              leading: const Icon(Icons.announcement),
              title: const Text('Announcements'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Announcements page
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt),
              title: const Text('Receipts'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Receipts page
              },
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Reminders'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to Reminders page
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Text(
              'Hi $studentName!',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),

            // Assignments Section
            const Text(
              'Assignments',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  SummaryCard(title: 'Math Assignment', subtitle: 'Due Jan 20'),
                  SummaryCard(title: 'Physics Lab', subtitle: 'Due Jan 22'),
                  SummaryCard(title: 'Chemistry Quiz', subtitle: 'Due Jan 25'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Upcoming Classes Section
            const Text(
              'Upcoming Classes',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  SummaryCard(title: 'Mathematics 101', subtitle: 'Today 10:00 AM'),
                  SummaryCard(title: 'Physics 102', subtitle: 'Today 1:00 PM'),
                  SummaryCard(title: 'Chemistry 103', subtitle: 'Tomorrow 9:00 AM'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Announcements Section
            const Text(
              'Announcements',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                children: const [
                  AnnouncementTile(
                    title: 'School Closed',
                    description: 'The school will be closed on Jan 25 due to public holiday.',
                  ),
                  AnnouncementTile(
                    title: 'New Library Timings',
                    description: 'Library opens from 8 AM to 6 PM.',
                  ),
                  AnnouncementTile(
                    title: 'Exam Schedule',
                    description: 'End-of-semester exams start Feb 10.',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Summary card for Assignments / Upcoming Classes
class SummaryCard extends StatelessWidget {
  const SummaryCard({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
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
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle),
        ],
      ),
    );
  }
}

// Announcement Tile
class AnnouncementTile extends StatelessWidget {
  const AnnouncementTile({super.key, required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          // TODO: Navigate to detailed announcement page
        },
      ),
    );
  }
}

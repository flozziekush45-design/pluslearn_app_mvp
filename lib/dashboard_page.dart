import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'assignments_page.dart';
import 'enrolled_courses_page.dart';
import 'reminders_page.dart';
import 'announcements_page.dart';
import 'timetable_page.dart';
import 'submissions_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key, required this.studentName});

  final String studentName;

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      // ================= DRAWER =================
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(widget.studentName),
              accountEmail: const Text('student@email.com'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: Colors.deepPurple),
              ),
              decoration: const BoxDecoration(color: Colors.deepPurple),
            ),

            _drawerItem(context, Icons.book, 'Enrolled Courses', EnrolledCoursesPage()),
            _drawerItem(context, Icons.assignment, 'Assignments', AssignmentsPage()),
            _drawerItem(context, Icons.upload_file, 'Submissions', SubmissionsPage()),
            _drawerItem(context, Icons.schedule, 'Timetable', TimetablePage()),
            _drawerItem(context, Icons.announcement, 'Announcements', AnnouncementsPage()),
            _drawerItem(context, Icons.notifications, 'My Reminders', RemindersPage()),
          ],
        ),
      ),

      // ================= BODY =================
      body: Row(
        children: [
          // ===== LEFT ICON SHORTCUTS =====
          Container(
            width: 56,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              border: Border(
                right: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            child: Column(
              children: [
                const SizedBox(height: 24),
                _sideIcon(context, Icons.book, EnrolledCoursesPage()),
                _sideIcon(context, Icons.assignment, AssignmentsPage()),
                _sideIcon(context, Icons.upload_file, SubmissionsPage()),
                _sideIcon(context, Icons.schedule, TimetablePage()),
                _sideIcon(context, Icons.announcement, AnnouncementsPage()),
                _sideIcon(context, Icons.notifications, RemindersPage()),
              ],
            ),
          ),

          // ===== MAIN CONTENT =====
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  Text(
                    'Hi ${widget.studentName}!',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ================= UPCOMING CLASSES =================
                  _sectionTitle('Upcoming Classes', Icons.schedule),
                  SizedBox(
                    height: 100,
                    child: StreamBuilder<QuerySnapshot>(
                      stream: firestore.collection('classes').snapshots(),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return const Center(child: CircularProgressIndicator());
                        }

                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return const Text('No upcoming classes');
                        }

                        return ListView(
                          scrollDirection: Axis.horizontal,
                          children: snapshot.data!.docs.map((doc) {
                            final data = doc.data() as Map<String, dynamic>;
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => TimetablePage(),
                                  ),
                                );
                              },
                              child: Container(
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
                                      data['title'] ?? 'No Title',
                                      style: const TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(data['subtitle'] ?? ''),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ================= ASSIGNMENTS =================
                  _sectionTitle('Assignments', Icons.assignment_outlined),
                  StreamBuilder<QuerySnapshot>(
                    stream: firestore.collection('assignments').snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const CircularProgressIndicator();
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Text('No assignments yet');
                      }

                      return Column(
                        children: snapshot.data!.docs.map((doc) {
                          final data = doc.data() as Map<String, dynamic>;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.assignment_outlined),
                            title: Text(data['title'] ?? ''),
                            subtitle: Text(data['subtitle'] ?? ''),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => AssignmentsPage()),
                              );
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  // ================= ANNOUNCEMENTS =================
                  _sectionTitle('Announcements', Icons.campaign_outlined),
                  StreamBuilder<QuerySnapshot>(
                    stream: firestore.collection('announcements').snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const CircularProgressIndicator();
                      }

                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Text('No announcements');
                      }

                      return Column(
                        children: snapshot.data!.docs.map((doc) {
                          final data = doc.data() as Map<String, dynamic>;
                          return ListTile(
                            contentPadding: EdgeInsets.zero,
                            leading: const Icon(Icons.campaign_outlined),
                            title: Text(data['title'] ?? ''),
                            subtitle: Text(data['subtitle'] ?? ''),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => AnnouncementsPage(),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= HELPERS =================

  Widget _drawerItem(BuildContext context, IconData icon, String label, Widget page) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }

  Widget _sideIcon(BuildContext context, IconData icon, Widget page) {
    return IconButton(
      icon: Icon(icon, color: Colors.deepPurple),
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
    );
  }

  Widget _sectionTitle(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 22, color: Colors.deepPurple),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

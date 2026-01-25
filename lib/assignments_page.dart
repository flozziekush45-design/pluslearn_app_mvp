import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AssignmentsPage extends StatelessWidget {
  const AssignmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignments'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: StreamBuilder<QuerySnapshot>(
          stream: firestore.collection('assignments').snapshots(),
          builder: (context, snapshot) {
            // 🔄 Loading
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            // ❌ No data
            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(
                child: Text(
                  'No assignments available',
                  style: TextStyle(fontSize: 16),
                ),
              );
            }

            final assignments = snapshot.data!.docs;

            return ListView.builder(
              itemCount: assignments.length,
              itemBuilder: (context, index) {
                final data =
                    assignments[index].data() as Map<String, dynamic>;

                final title = data['title'] ?? 'Untitled';
                final subject = data['subject'] ?? '';
                final due = data['due'] ?? '';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(title),
                    subtitle: Text('$subject • Due: $due'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      // Future: assignment details / submission
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

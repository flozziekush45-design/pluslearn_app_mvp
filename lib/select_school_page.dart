import 'package:flutter/material.dart';
import 'login_page.dart';

class SelectSchoolPage extends StatefulWidget {
  const SelectSchoolPage({super.key});

  @override
  State<SelectSchoolPage> createState() => _SelectSchoolPageState();
}

class _SelectSchoolPageState extends State<SelectSchoolPage> {
  final List<String> allSchools = const [
    'Maseno University',
    'University of Nairobi',
    'Strathmore University',
    'Kenyatta University',
    'Moi University',
    'Egerton University',
    'Jomo Kenyatta University of Agriculture and Technology',
    'Daystar University',
  ];

  late List<String> filteredSchools;

  @override
  void initState() {
    super.initState();
    filteredSchools = allSchools;
  }

  void _filterSchools(String query) {
    setState(() {
      filteredSchools = allSchools
          .where(
            (school) => school.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Your School'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search for your school',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: _filterSchools,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredSchools.length,
              itemBuilder: (context, index) {
                final schoolName = filteredSchools[index];

                return ListTile(
                  title: Text(schoolName),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LoginPage(
                          schoolName: schoolName, // ✅ exact Firestore doc ID
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

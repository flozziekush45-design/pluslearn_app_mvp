import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.schoolName});

  final String schoolName;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController admissionController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    admissionController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    // For now, we just navigate to the Dashboard
    // You can replace 'Daniel Kone' with dynamic value later
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DashboardPage(studentName: 'Daniel Kone'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Login - ${widget.schoolName}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: admissionController,
              decoration: const InputDecoration(
                labelText: 'Admission Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _login,
                child: const Text('Login'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

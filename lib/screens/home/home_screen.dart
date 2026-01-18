import 'package:flutter/material.dart';
import 'package:myapp/services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthService authService = AuthService(); // Consider using Provider

    return Scaffold(
      appBar: AppBar(
        title: const Text('My E-books'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await authService.signOut();
              // GoRouter's refreshListenable will handle the redirect
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome! Your e-books will appear here.'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement file picking
        },
        child: const Icon(Icons.add),
        tooltip: 'Upload E-book',
      ),
    );
  }
}

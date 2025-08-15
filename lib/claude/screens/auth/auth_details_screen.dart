import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeAuthDetailsScreen extends StatelessWidget {
  const ClaudeAuthDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Auth Details'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 60, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'Auth Details Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.goNamed('search'),
              child: Text('Complete Auth'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ClaudeProfileScreen extends StatelessWidget {
  const ClaudeProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.person, size: 60, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'Profile Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'Static screen - no navigation buttons',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            SizedBox(height: 10),
            Text(
              'Back button navigates to first tab',
              style: TextStyle(fontSize: 14, color: Colors.green.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeAuthScreen extends StatelessWidget {
  const ClaudeAuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Auth Flow'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock, size: 60, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'Auth Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.goNamed('authDetails'),
              child: Text('Auth Details'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.goNamed('search'),
              child: Text('Enter App'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeResponsesScreen extends StatelessWidget {
  const ClaudeResponsesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Responses'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.chat, size: 60, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'Responses Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.goNamed('responsesData'),
              child: Text('Go to Data'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.goNamed('responsesViewPager'),
              child: Text('Go to ViewPager'),
            ),
          ],
        ),
      ),
    );
  }
}

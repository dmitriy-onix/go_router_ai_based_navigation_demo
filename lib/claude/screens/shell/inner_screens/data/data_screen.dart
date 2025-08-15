import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeDataScreen extends StatelessWidget {
  final String title;
  final String parentRoute;

  const ClaudeDataScreen({
    super.key,
    required this.title,
    required this.parentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), backgroundColor: Colors.blue.shade100),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.data_usage, size: 60, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              title,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              'Parent: $parentRoute',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => _navigateToDetails(context),
              child: Text('Go to Details'),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToDetails(BuildContext context) {
    if (parentRoute == 'search') {
      context.goNamed('searchDataDetails');
    } else if (parentRoute == 'responses') {
      context.goNamed('responsesDataDetails');
    }
  }
}

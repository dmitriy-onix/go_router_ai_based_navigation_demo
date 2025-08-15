import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeDataDetailsScreen extends StatelessWidget {
  final String title;
  final String parentRoute;

  const ClaudeDataDetailsScreen({
    super.key,
    required this.title,
    required this.parentRoute,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.indigo.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.details, size: 60, color: Colors.indigo),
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
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => _navigateToSearch(context),
                  child: Text('Show Search'),
                ),
                ElevatedButton(
                  onPressed: () => _navigateToResponses(context),
                  child: Text('Show Responses'),
                ),
              ],
            ),
            SizedBox(height: 20),
            Text(
              'Navigation uses Go Router properly',
              style: TextStyle(fontSize: 12, color: Colors.green.shade600),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToSearch(BuildContext context) {
    // Navigate to Search tab (index 0) - always clean
    context.goNamed('search');
  }

  void _navigateToResponses(BuildContext context) {
    // Navigate to Responses tab (index 2)
    context.goNamed('responses');
  }
}

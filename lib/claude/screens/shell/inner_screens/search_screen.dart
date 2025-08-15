import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeSearchScreen extends StatelessWidget {
  const ClaudeSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Search'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search, size: 60, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'Search Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.goNamed('searchData'),
              child: Text('Go to Data'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.goNamed('favoritesInner'),
              child: Text('Go to Favorites Inner'),
            ),
          ],
        ),
      ),
    );
  }
}

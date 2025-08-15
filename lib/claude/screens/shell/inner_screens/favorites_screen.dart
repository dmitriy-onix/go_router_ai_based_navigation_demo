import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeFavoritesScreen extends StatelessWidget {
  const ClaudeFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorites'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite, size: 60, color: Colors.orange),
            SizedBox(height: 20),
            Text(
              'Favorites Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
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

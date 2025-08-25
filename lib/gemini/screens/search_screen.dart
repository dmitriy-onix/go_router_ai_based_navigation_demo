import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiSearchScreen extends StatelessWidget {
  const GeminiSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.pushNamed('nested-flow-1'),
              child: const Text('Go to Nested Flow'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.pushNamed('favorites-inner'),
              child: const Text('Go to Favorites Inner'),
            ),
          ],
        ),
      ),
    );
  }
}

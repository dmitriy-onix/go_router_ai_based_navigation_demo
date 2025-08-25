import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiResponsesScreen extends StatelessWidget {
  const GeminiResponsesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responses')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.pushNamed('viewpager-1'),
              child: const Text('Go to ViewPager Flow'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.pushNamed('nested-flow-1'),
              child: const Text('Go to Nested Flow'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiLoginScreen extends StatelessWidget {
  const GeminiLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.goNamed('search'),
              child: const Text('Simulate Login & Go to App'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.goNamed('auth-details'),
              child: const Text('Go to Auth Details'),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiSplashScreen extends StatelessWidget {
  const GeminiSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.goNamed('login'),
              child: const Text('Go to Login Flow'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.goNamed('search'),
              child: const Text('Go to Main App (Search)'),
            ),
          ],
        ),
      ),
    );
  }
}

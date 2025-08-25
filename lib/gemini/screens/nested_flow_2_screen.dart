import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiNestedFlowScreen2 extends StatelessWidget {
  const GeminiNestedFlowScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Flow - Screen 2')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('End of Nested Flow'),
            const SizedBox(height: 20),
            ElevatedButton(
              // Use goNamed to switch to the Search tab and reset its stack
              onPressed: () => context.goNamed('search'),
              child: const Text('Go to Search Tab'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              // Use goNamed to switch to the Responses tab and reset its stack
              onPressed: () => context.goNamed('responses'),
              child: const Text('Go to Responses Tab'),
            ),
          ],
        ),
      ),
    );
  }
}

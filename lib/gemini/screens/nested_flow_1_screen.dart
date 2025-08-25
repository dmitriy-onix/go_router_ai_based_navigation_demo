import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiNestedFlowScreen1 extends StatelessWidget {
  const GeminiNestedFlowScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Flow - Screen 1')),
      body: Center(
        child: ElevatedButton(
          // Use pushNamed to keep the back button history correct
          onPressed: () => context.pushNamed('nested-flow-2'),
          child: const Text('Go to Screen 2'),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class GeminiAuthDetailsScreen extends StatelessWidget {
  const GeminiAuthDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auth Details Screen')),
      body: const Center(
        child: Text('This is the second screen in the auth flow.'),
      ),
    );
  }
}
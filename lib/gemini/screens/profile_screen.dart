import 'package:flutter/material.dart';

class GeminiProfileScreen extends StatelessWidget {
  const GeminiProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(child: Text('This is the static Profile screen.')),
    );
  }
}

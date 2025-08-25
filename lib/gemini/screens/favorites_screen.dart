import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiFavoritesScreen extends StatelessWidget {
  const GeminiFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.pushNamed('favorites-inner'),
          child: const Text('Go to Favorites Inner'),
        ),
      ),
    );
  }
}

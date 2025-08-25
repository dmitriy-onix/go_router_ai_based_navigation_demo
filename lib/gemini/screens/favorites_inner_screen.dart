import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiFavoritesInnerScreen extends StatelessWidget {
  const GeminiFavoritesInnerScreen({super.key});

  void _navigateToFavoritesTab(BuildContext context) {
    // This ensures we always go to the Favorites tab, resetting its state.
    context.goNamed('favorites');
  }

  @override
  Widget build(BuildContext context) {
    // This PopScope handles the Android back button for this specific screen.
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _navigateToFavoritesTab(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Favorites Inner Screen'),
          // The AppBar back button is also handled manually.
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => _navigateToFavoritesTab(context),
          ),
        ),
        body: const Center(
          child: Text('This screen appears without a bottom nav bar.'),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/bottom_navigation.dart';

class ClaudeMainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const ClaudeMainShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          _handleBackButton(context);
        }
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: ClaudeBottomNavigation(
          navigationShell: navigationShell,
        ),
      ),
    );
  }

  void _handleBackButton(BuildContext context) {
    // Check if we're on the first tab (Search - index 0)
    if (navigationShell.currentIndex == 0) {
      // On first tab, check if we can go back in Go Router's navigation
      if (GoRouter.of(context).canPop()) {
        // If there's something in the navigation stack, go back
        GoRouter.of(context).pop();
      } else {
        // If navigation stack is empty on first tab, close the app
        SystemNavigator.pop();
      }
    } else {
      // If not on first tab, navigate to first tab (Search)
      navigationShell.goBranch(0);
    }
  }
}

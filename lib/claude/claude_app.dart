import 'package:flutter/material.dart';
import 'package:go_router_ai_based_navigation_demo/claude/router/app_router.dart';

class ClaudeNavigationApp extends StatelessWidget {
  const ClaudeNavigationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Claude Navigation App',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      routerConfig: ClaudeAppRouter.router,
    );
  }
}

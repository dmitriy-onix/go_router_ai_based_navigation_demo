import 'package:flutter/material.dart';
import 'package:go_router_ai_based_navigation_demo/claude/claude_app.dart';

Future<void> mainClaude() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ClaudeNavigationApp());
}

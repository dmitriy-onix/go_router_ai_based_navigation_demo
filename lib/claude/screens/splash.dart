import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeSplashScreen extends StatelessWidget {
  const ClaudeSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.flash_on, size: 80, color: Colors.blue),
            SizedBox(height: 20),
            Text(
              'Splash Screen',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => context.goNamed('auth'),
              child: Text('Go to Auth'),
            ),
          ],
        ),
      ),
    );
  }
}

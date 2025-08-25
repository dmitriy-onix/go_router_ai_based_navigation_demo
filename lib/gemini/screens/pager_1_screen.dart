import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class GeminiViewPagerScreen1 extends StatelessWidget {
  const GeminiViewPagerScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ViewPager Flow - Screen 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.pushNamed('viewpager-2'),
          child: const Text('Go to Screen 2'),
        ),
      ),
    );
  }
}

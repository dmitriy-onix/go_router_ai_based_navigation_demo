import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeViewPagerScreen extends StatelessWidget {
  final String title;

  const ClaudeViewPagerScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          // Navigate back to responses screen
          context.goNamed('responses');
        }
      },
      child: DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            title: Text(title),
            backgroundColor: Colors.green.shade100,
            bottom: TabBar(
              labelColor: Colors.green.shade800,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.green,
              tabs: [
                Tab(icon: Icon(Icons.looks_one), text: 'Tab 1'),
                Tab(icon: Icon(Icons.looks_two), text: 'Tab 2'),
                Tab(icon: Icon(Icons.looks_3), text: 'Tab 3'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              ClaudeTabContent(tabName: 'Tab 1', color: Colors.red.shade100),
              ClaudeTabContent(tabName: 'Tab 2', color: Colors.green.shade100),
              ClaudeTabContent(tabName: 'Tab 3', color: Colors.blue.shade100),
            ],
          ),
        ),
      ),
    );
  }
}

class ClaudeTabContent extends StatelessWidget {
  final String tabName;
  final Color color;

  const ClaudeTabContent({required this.tabName, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: color,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.tab, size: 60, color: Colors.grey.shade700),
            SizedBox(height: 20),
            Text(
              tabName,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Swipe left/right to navigate tabs',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            SizedBox(height: 10),
            Text(
              'Physical back button handled with PopScope',
              style: TextStyle(fontSize: 12, color: Colors.green.shade600),
            ),
          ],
        ),
      ),
    );
  }
}

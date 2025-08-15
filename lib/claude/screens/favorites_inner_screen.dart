import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ClaudeFavoritesInnerScreen extends StatelessWidget {
  const ClaudeFavoritesInnerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          context.goNamed('favorites');
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Favorites Inner'),
          backgroundColor: Colors.purple.shade100,
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () => context.goNamed('favorites'),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.favorite_border, size: 60, color: Colors.purple),
              SizedBox(height: 20),
              Text(
                'Favorites Inner Screen',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Text(
                'No Bottom Navigation Here',
                style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
              ),
              SizedBox(height: 20),
              Text(
                'Back button always goes to Favorites tab',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
              ),
              SizedBox(height: 10),
              Text(
                'Physical back button handled with PopScope',
                style: TextStyle(fontSize: 12, color: Colors.green.shade600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

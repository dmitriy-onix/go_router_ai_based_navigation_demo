import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// --- 1. Main Application Entry Point ---


class GeminiApp extends StatelessWidget {
  const GeminiApp({super.key});

  @override
  Widget build(BuildContext context) {
    // The router is now self-contained and defined below.
    final appRouter = GeminiAppRouter();

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Gemini Navigation App',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),
        ),
      ),
      routerConfig: appRouter.router,
    );
  }
}

// --- 2. GoRouter Configuration ---
class GeminiAppRouter {
  late final GoRouter router;

  GeminiAppRouter() {
    router = GoRouter(
      initialLocation: '/splash',
      routes: [
        GoRoute(
          name: 'splash',
          path: '/splash',
          builder: (context, state) => const GeminiSplashScreen(),
        ),
        GoRoute(
          name: 'login',
          path: '/login',
          builder: (context, state) => const GeminiLoginScreen(),
          routes: [
            GoRoute(
              name: 'auth-details',
              path: 'auth-details',
              builder: (context, state) => const GeminiAuthDetailsScreen(),
            ),
          ],
        ),
        // Shell route for main app with bottom navigation
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return GeminiShellScreen(navigationShell: navigationShell);
          },
          branches: [
            _buildBranch(
              path: '/search',
              name: 'search',
              initialScreen: const GeminiSearchScreen(),
            ),
            _buildBranch(
              path: '/favorites',
              name: 'favorites',
              initialScreen: const GeminiFavoritesScreen(),
            ),
            _buildBranch(
              path: '/responses',
              name: 'responses',
              initialScreen: const GeminiResponsesScreen(),
            ),
            _buildBranch(
              path: '/profile',
              name: 'profile',
              initialScreen: const GeminiProfileScreen(),
            ),
          ],
        ),
        // Top-level routes for flows that cover the bottom nav bar
        GoRoute(
          name: 'nested-flow-1',
          path: '/nested-flow-1',
          builder: (context, state) => const GeminiNestedFlowScreen1(),
        ),
        GoRoute(
          name: 'nested-flow-2',
          path: '/nested-flow-2',
          builder: (context, state) => const GeminiNestedFlowScreen2(),
        ),
        GoRoute(
          name: 'favorite-detail',
          path: '/favorite-detail',
          builder: (context, state) => const GeminiFavoriteDetailScreen(),
        ),
        GoRoute(
          name: 'viewpager-1',
          path: '/viewpager-1',
          builder: (context, state) => const GeminiViewPagerScreen1(),
        ),
        GoRoute(
          name: 'viewpager-2',
          path: '/viewpager-2',
          builder: (context, state) => const GeminiViewPagerScreen2(),
        ),
      ],
    );
  }

  StatefulShellBranch _buildBranch({
    required String path,
    required String name,
    required Widget initialScreen,
  }) {
    return StatefulShellBranch(
      routes: [
        GoRoute(
          path: path,
          name: name,
          builder: (context, state) => initialScreen,
        ),
      ],
    );
  }
}

// --- 3. All Screen Widgets ---

// --- Splash & Auth Screens ---

class GeminiSplashScreen extends StatelessWidget {
  const GeminiSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Welcome')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.goNamed('login'),
              child: const Text('Go to Login Flow'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.goNamed('search'),
              child: const Text('Go to Main App (Search)'),
            ),
          ],
        ),
      ),
    );
  }
}

class GeminiLoginScreen extends StatelessWidget {
  const GeminiLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.goNamed('search'),
              child: const Text('Simulate Login & Go to App'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.goNamed('auth-details'),
              child: const Text('Go to Auth Details'),
            ),
          ],
        ),
      ),
    );
  }
}

class GeminiAuthDetailsScreen extends StatelessWidget {
  const GeminiAuthDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Auth Details Screen')),
      body: const Center(child: Text('This is the second screen in the auth flow.')),
    );
  }
}

// --- Shell Screen ---

class GeminiShellScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const GeminiShellScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(index),
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorites'),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: 'Responses'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// --- Main Tab Screens ---

class GeminiSearchScreen extends StatelessWidget {
  const GeminiSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.goNamed('nested-flow-1'),
          child: const Text('Go to Nested Flow'),
        ),
      ),
    );
  }
}

class GeminiFavoritesScreen extends StatelessWidget {
  const GeminiFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.goNamed('favorite-detail'),
          child: const Text('Go to Favorite Detail'),
        ),
      ),
    );
  }
}

class GeminiResponsesScreen extends StatelessWidget {
  const GeminiResponsesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Responses')),
      body: const Center(child: Text('Responses Screen')),
    );
  }
}

class GeminiProfileScreen extends StatelessWidget {
  const GeminiProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.goNamed('viewpager-1'),
              child: const Text('Go to ViewPager Flow'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.goNamed('login'),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blueGrey),
              child: const Text('Go to Auth Flow'),
            ),
          ],
        ),
      ),
    );
  }
}

// --- Nested Flow Screens ---

class GeminiNestedFlowScreen1 extends StatelessWidget {
  const GeminiNestedFlowScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Flow - Screen 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.goNamed('nested-flow-2'),
          child: const Text('Go to Screen 2'),
        ),
      ),
    );
  }
}

class GeminiNestedFlowScreen2 extends StatelessWidget {
  const GeminiNestedFlowScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Flow - Screen 2')),
      body: const Center(child: Text('End of Nested Flow')),
    );
  }
}

// --- Favorites Flow Screen ---

class GeminiFavoriteDetailScreen extends StatelessWidget {
  const GeminiFavoriteDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Detail')),
      body: const Center(child: Text('This is a favorite item\'s detail screen.')),
    );
  }
}

// --- ViewPager Flow Screens ---

class GeminiViewPagerScreen1 extends StatelessWidget {
  const GeminiViewPagerScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ViewPager Flow - Screen 1')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => context.goNamed('viewpager-2'),
          child: const Text('Go to Screen 2'),
        ),
      ),
    );
  }
}

class GeminiViewPagerScreen2 extends StatelessWidget {
  const GeminiViewPagerScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ViewPager Flow - Screen 2')),
      body: const Center(child: Text('End of ViewPager Flow')),
    );
  }
}

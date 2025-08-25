import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
            // Each branch is a tab with its own navigation stack
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/search',
                  name: 'search',
                  builder: (context, state) => const GeminiSearchScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/favorites',
                  name: 'favorites',
                  builder: (context, state) => const GeminiFavoritesScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/responses',
                  name: 'responses',
                  builder: (context, state) => const GeminiResponsesScreen(),
                ),
              ],
            ),
            StatefulShellBranch(
              routes: [
                GoRoute(
                  path: '/profile',
                  name: 'profile',
                  builder: (context, state) => const GeminiProfileScreen(),
                ),
              ],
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
          name: 'favorites-inner',
          path: '/favorites-inner',
          builder: (context, state) => const GeminiFavoritesInnerScreen(),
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
}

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
      body: const Center(
        child: Text('This is the second screen in the auth flow.'),
      ),
    );
  }
}

class GeminiShellScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const GeminiShellScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    // This PopScope handles the Android back button behavior for the main tabs.
    return PopScope(
      canPop: navigationShell.currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && navigationShell.currentIndex != 0) {
          // If not on the first tab, navigate to the first tab.
          navigationShell.goBranch(0);
        }
      },
      child: Scaffold(
        body: navigationShell,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navigationShell.currentIndex,
          onTap: (index) => navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          ),
          selectedItemColor: Colors.orange,
          unselectedItemColor: Colors.grey,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.mail), label: 'Responses'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

class GeminiSearchScreen extends StatelessWidget {
  const GeminiSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.pushNamed('nested-flow-1'),
              child: const Text('Go to Nested Flow'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.pushNamed('favorites-inner'),
              child: const Text('Go to Favorites Inner'),
            ),
          ],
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
          onPressed: () => context.pushNamed('favorites-inner'),
          child: const Text('Go to Favorites Inner'),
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => context.pushNamed('viewpager-1'),
              child: const Text('Go to ViewPager Flow'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.pushNamed('nested-flow-1'),
              child: const Text('Go to Nested Flow'),
            ),
          ],
        ),
      ),
    );
  }
}

class GeminiProfileScreen extends StatelessWidget {
  const GeminiProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(child: Text('This is the static Profile screen.')),
    );
  }
}

class GeminiNestedFlowScreen1 extends StatelessWidget {
  const GeminiNestedFlowScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nested Flow - Screen 1')),
      body: Center(
        child: ElevatedButton(
          // Use pushNamed to keep the back button history correct
          onPressed: () => context.pushNamed('nested-flow-2'),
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('End of Nested Flow'),
            const SizedBox(height: 20),
            ElevatedButton(
              // Use goNamed to switch to the Search tab and reset its stack
              onPressed: () => context.goNamed('search'),
              child: const Text('Go to Search Tab'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              // Use goNamed to switch to the Responses tab and reset its stack
              onPressed: () => context.goNamed('responses'),
              child: const Text('Go to Responses Tab'),
            ),
          ],
        ),
      ),
    );
  }
}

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

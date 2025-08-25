import 'package:go_router/go_router.dart';

import '../screens/auth_details.dart';
import '../screens/favorites_inner_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/login_screen.dart';
import '../screens/nested_flow_1_screen.dart';
import '../screens/nested_flow_2_screen.dart';
import '../screens/pager_1_screen.dart';
import '../screens/pager_2_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/response_screen.dart';
import '../screens/search_screen.dart';
import '../screens/shell_screen.dart';
import '../screens/splash_screen.dart';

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

import 'package:go_router/go_router.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/auth/auth_details_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/auth/auth_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/favorites_inner_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/inner_screens/data/data_details_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/inner_screens/data/data_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/inner_screens/favorites_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/inner_screens/profile_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/inner_screens/response/response_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/inner_screens/response/view_pager_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/inner_screens/search_screen.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/shell/main_shell.dart';
import 'package:go_router_ai_based_navigation_demo/claude/screens/splash.dart';

class ClaudeAppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      // Splash Screen
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => ClaudeSplashScreen(),
      ),

      // Auth Flow
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => ClaudeAuthScreen(),
        routes: [
          GoRoute(
            path: '/details',
            name: 'authDetails',
            builder: (context, state) => ClaudeAuthDetailsScreen(),
          ),
        ],
      ),

      // Favorites Inner Screen (outside of shell - no bottom nav)
      GoRoute(
        path: '/favorites-inner',
        name: 'favoritesInner',
        builder: (context, state) => ClaudeFavoritesInnerScreen(),
      ),

      // Main Shell with Bottom Navigation
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ClaudeMainShell(navigationShell: navigationShell),
        branches: [
          // Search Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                name: 'search',
                builder: (context, state) => ClaudeSearchScreen(),
                routes: [
                  GoRoute(
                    path: '/data',
                    name: 'searchData',
                    builder: (context, state) => ClaudeDataScreen(
                      title: 'Search Data',
                      parentRoute: 'search',
                    ),
                    routes: [
                      GoRoute(
                        path: '/details',
                        name: 'searchDataDetails',
                        builder: (context, state) => ClaudeDataDetailsScreen(
                          title: 'Search Data Details',
                          parentRoute: 'search',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          // Favorites Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                name: 'favorites',
                builder: (context, state) => ClaudeFavoritesScreen(),
              ),
            ],
          ),
          // Responses Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/responses',
                name: 'responses',
                builder: (context, state) => ClaudeResponsesScreen(),
                routes: [
                  GoRoute(
                    path: '/data',
                    name: 'responsesData',
                    builder: (context, state) => ClaudeDataScreen(
                      title: 'Responses Data',
                      parentRoute: 'responses',
                    ),
                    routes: [
                      GoRoute(
                        path: '/details',
                        name: 'responsesDataDetails',
                        builder: (context, state) => ClaudeDataDetailsScreen(
                          title: 'Responses Data Details',
                          parentRoute: 'responses',
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: '/viewpager',
                    name: 'responsesViewPager',
                    builder: (context, state) =>
                        ClaudeViewPagerScreen(title: 'Responses ViewPager'),
                  ),
                ],
              ),
            ],
          ),
          // Profile Branch
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => ClaudeProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    redirect: (context, state) {
      if (state.matchedLocation == '/') {
        return '/splash';
      }
      return null;
    },
  );
}

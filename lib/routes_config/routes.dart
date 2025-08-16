import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_nav/pages/auth/auth_page.dart';
import 'package:go_router_nav/pages/auth/forgot_page.dart';
import 'package:go_router_nav/pages/auth/login_page.dart';
import 'package:go_router_nav/pages/bottom_navigation_page.dart';
import 'package:go_router_nav/pages/feed_details.dart';
import 'package:go_router_nav/pages/feeds_page.dart';
import 'package:go_router_nav/pages/home_page.dart';
import 'package:go_router_nav/pages/main_page.dart';
import 'package:go_router_nav/pages/not_found.dart';
import 'package:go_router_nav/pages/profile_page.dart';
import 'package:go_router_nav/pages/auth/register_page.dart';
import 'package:go_router_nav/pages/profile_page2.dart';
import 'package:go_router_nav/pages/settings_page.dart';
import 'package:go_router_nav/routes_config/routes_name.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey(
  debugLabel: 'root',
);
final GlobalKey<NavigatorState> shellNavigatorKey = GlobalKey(
  debugLabel: 'shell',
);

final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  redirect: (context, state) {
    print(state.name);
    print(state.path); // /auth/login
    print(state.fullPath); // /auth/login
    print(state.matchedLocation); // {}
    print(state.pathParameters.toString());
    print(state.pageKey.toString()); // [<'topLevel'>]
    return null;
  },
  errorBuilder: (context, state) {
    return const NotFound();
  },
  debugLogDiagnostics: true,
  routes: [
    GoRoute(
      path: '/',
      name: RoutesName.home,
      builder: (context, state) => const HomePage(),
    ),
    // Passing path parameters
    GoRoute(
      path: '/profile/:name/:age',
      name: RoutesName.profile,
      builder: (context, state) {
        final name = state.pathParameters['name'] ?? 'unknown';
        final age = state.pathParameters['age'] ?? '0';

        return ProfilePage(name: name, age: int.parse(age));
      },
    ),
    // Passing extra, User Object
    GoRoute(
      path: '/profile2',
      name: RoutesName.profile2,
      builder: (context, state) {
        final User user = state.extra as User;
        return ProfilePage2(user: user);
      },
    ),
    // Nested Routes
    GoRoute(
      path: '/auth',
      name: RoutesName.auth,
      builder: (context, state) => const AuthPage(),

      routes: [
        GoRoute(
          path: 'login',
          name: RoutesName.login,
          builder: (context, state) => const LoginPage(),
        ),
        GoRoute(
          path: 'register',
          name: RoutesName.register,
          builder: (context, state) => const RegisterPage(),
        ),
        GoRoute(
          path: 'forgot',
          name: RoutesName.forgotPassword,
          builder: (context, state) => const ForgotPage(),
        ),
      ],
    ),
    //! Bottom Navigation Bar Navigation
    StatefulShellRoute.indexedStack(
      parentNavigatorKey: rootNavigatorKey,
      builder: (context, state, navigationShell) {
        return BottomNavigationPage(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/main',
              name: RoutesName.main,
              builder: (context, state) => const MainPage(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/feeds',
              name: RoutesName.feeds,
              builder: (context, state) => const FeedsPage(),
              routes: [
                // Do not display the bottom navigation bar,
                // While displying the feed details page.
                GoRoute(
                  parentNavigatorKey: rootNavigatorKey,
                  path: '/feedDetails',
                  name: RoutesName.feedDetails,
                  builder: (context, state) => const FeedDetails(),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              name: RoutesName.settings,
              builder: (context, state) => const SettingsPage(),
            ),
          ],
        ),
      ],
      // navigatorContainerBuilder: navigatorContainerBuilder,
    ),
  ],
);

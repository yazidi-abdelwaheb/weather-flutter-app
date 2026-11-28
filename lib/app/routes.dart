import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/features/home/index.dart';
import 'package:my_app/features/home/pages/contact.dart';
import 'package:my_app/features/home/pages/country.dart';
import 'package:my_app/features/home/pages/gallery.dart';
import 'package:my_app/features/home/pages/home.dart';
import 'package:my_app/features/home/pages/setting.dart';
import 'package:my_app/features/home/pages/weather.dart';
import 'package:my_app/features/auth/signin.dart';
import 'package:my_app/features/auth/signup.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) async {
    final preferences = await SharedPreferences.getInstance();
    final isAuthenticated = preferences.getBool('isAuthenticated') ?? false;
    final location = state.uri.path;

    if (location == '/') {
      return isAuthenticated ? '/home' : '/sign-in';
    }

    if (location.startsWith('/home') && !isAuthenticated) {
      return '/sign-in';
    }

    if ((location == '/sign-in' || location == '/sign-up') && isAuthenticated) {
      return '/home';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SizedBox.shrink(),
    ),
    GoRoute(
      path: '/sign-in',
      builder: (context, state) => Signin(),
    ),
    GoRoute(
      path: '/sign-up',
      builder: (context, state) => Signup(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          HomeIndex(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              builder: (context, state) => const Home(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home/weather',
              builder: (context, state) => const Weather(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home/gallery',
              builder: (context, state) => const Gallery(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home/country',
              builder: (context, state) => const Country(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home/contact',
              builder: (context, state) => const Contact(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home/setting',
              builder: (context, state) => const Setting(),
            ),
          ],
        ),
      ],
    ),
  ],
);

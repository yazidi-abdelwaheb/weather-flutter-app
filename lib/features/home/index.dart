import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_app/shared/widgets/appbar.dart';
import 'package:my_app/shared/widgets/drawer.dart';
import 'package:my_app/features/home/menu.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeIndex extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const HomeIndex({super.key, required this.navigationShell});

  Future<void> handleSignOut(BuildContext context) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool('isAuthenticated', false);
    if (context.mounted) {
      context.go('/sign-in');
    }
  }

  void navigateToPage(int index) {
    navigationShell.goBranch(index);
  }

  @override
  Widget build(BuildContext context) {
    final selectedIndex = navigationShell.currentIndex;

    return Scaffold(
      appBar: CustomAppBar(title: pages[selectedIndex].title),
      drawer: CustomDrawer(
        pages: pages,
        selectedIndex: selectedIndex,
        onItemSelected: navigateToPage,
        onSignOut: () => handleSignOut(context),
      ),
      body: navigationShell,
    );
  }
}

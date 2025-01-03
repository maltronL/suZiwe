import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithBottomNav extends StatelessWidget {
  final Widget child;

  const ScaffoldWithBottomNav({
    super.key,
    required this.child,
  });
  // TODO Find the best way to implement the bottom nav bar, Also it should be visible in every primary screen that we decide to put here

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: Consumer(
        builder: (context, ref, _) {
          final currentLocation = GoRouterState.of(context).uri.toString();
          return NavigationBar(
            selectedIndex: _calculateSelectedIndex(currentLocation),
            onDestinationSelected: (index) {
              _onItemTapped(index, context);
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.account_balance_wallet),
                label: 'Budget',
              ),
              NavigationDestination(
                icon: Icon(Icons.shopping_cart),
                label: 'Shopping',
              ),
            ],
          );
        },
      ),
    );
  }

  int _calculateSelectedIndex(String location) {
    if (location.startsWith('/home')) return 0;
    if (location.startsWith('/budget')) return 1;
    if (location.startsWith('/shopping')) return 2;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.go('/home');
        break;
      case 1:
        context.go('/budget');
        break;
      case 2:
        context.go('/shopping');
        break;
    }
  }
}

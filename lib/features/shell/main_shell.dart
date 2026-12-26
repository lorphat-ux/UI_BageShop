import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../home/home_screen.dart';
import '../menu/menu_screen.dart';
import '../cart/cart_screen.dart';
import '../profile/profile_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _idx = 0;

  static const _pages = [
    HomeScreen(),
    MenuScreen(),
    CartScreen(),
    ProfileScreen(),
  ];

  NavigationDestination _item(IconData icon, IconData active, String label) {
    return NavigationDestination(
      icon: Icon(icon, color: Colors.grey.shade600),
      selectedIcon: Icon(active, color: kPrimary),
      label: label,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps each tab's scroll position and state
      body: IndexedStack(index: _idx, children: _pages),
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? kPrimary : Colors.grey.shade600,
            );
          }),
        ),
        child: NavigationBar(
          height: 70,
          backgroundColor: Colors.white,
          indicatorColor: kPrimary.withAlpha(36),
          selectedIndex: _idx,
          onDestinationSelected: (i) => setState(() => _idx = i),
          destinations: [
            _item(Icons.home_outlined, Icons.home_rounded, 'Home'),
            _item(Icons.restaurant_menu_outlined, Icons.restaurant_menu, 'Menu'),
            _item(Icons.shopping_cart_outlined, Icons.shopping_cart, 'Cart'),
            _item(Icons.person_outline, Icons.person, 'Profile'),
          ],
        ),
      ),
    );
  }
}
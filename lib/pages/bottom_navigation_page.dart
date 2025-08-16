import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BottomNavigationPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const BottomNavigationPage({super.key, required this.navigationShell});

  void _onTap(int index) {
    // initialLocation -> When we go deep inside while navigating,
    // we can click the bottom navigation button to return to our initial page.
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard")),
      body: Center(child: navigationShell),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) => _onTap(value),
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.data_usage_sharp),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.data_usage_sharp),
            label: "Feeds",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.data_usage_sharp),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}

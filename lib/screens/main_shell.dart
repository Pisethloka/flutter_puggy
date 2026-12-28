import 'package:flutter/material.dart';
import 'package:notebook/widgets/morrow_botton_nav.dart';
/// Holds the 3 main tabs (Notes, Search, Settings) and the shared bottom bar.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  // We'll swap these placeholders for the real screens one by one
  final _pages = const [
    Center(child: Text('Notes Screen')),
    Center(child: Text('Search Screen')),
    Center(child: Text('Settings Screen')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack keeps each tab's scroll & text state alive when switching
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: MorrowBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
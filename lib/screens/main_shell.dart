import 'package:flutter/material.dart';
import 'package:notebook/screens/notebook_screen.dart';
import 'package:notebook/widgets/morrow_botton_nav.dart';

/// Holds the 3 main tabs (Notes, Search, Settings) and the shared bottom bar.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      NotebookScreen(onSearchTap: () => setState(() => _currentIndex = 1)),
      const Center(child: Text('Search Screen')),
      const Center(child: Text('Settings Screen')),
    ];
    return Scaffold(
      // IndexedStack keeps each tab's scroll & text state alive when switching
      body: IndexedStack(index: _currentIndex, children: pages),
      bottomNavigationBar: MorrowBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}

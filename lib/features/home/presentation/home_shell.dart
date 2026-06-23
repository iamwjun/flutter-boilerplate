import 'package:boilerplate/core/auth/auth_controller.dart';
import 'package:boilerplate/features/home/presentation/sample_tab_page.dart';
import 'package:flutter/material.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.authController});

  final AuthController authController;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  static const _tabs = [
    _HomeTab('星座', Icons.auto_awesome_outlined),
    _HomeTab('发现', Icons.explore_outlined),
    _HomeTab('在线', Icons.wifi_tethering),
    _HomeTab('消息', Icons.chat_bubble_outline),
    _HomeTab('我的', Icons.person_outline),
  ];

  @override
  Widget build(BuildContext context) {
    final currentTab = _tabs[_currentIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(currentTab.label),
        actions: [
          IconButton(
            tooltip: '退出登录',
            onPressed: widget.authController.logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [for (final tab in _tabs) SampleTabPage(title: tab.label)],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: [
          for (final tab in _tabs)
            NavigationDestination(
              icon: Icon(tab.icon),
              selectedIcon: Icon(_selectedIcon(tab.icon)),
              label: tab.label,
            ),
        ],
      ),
    );
  }

  IconData _selectedIcon(IconData icon) {
    return switch (icon) {
      Icons.auto_awesome_outlined => Icons.auto_awesome,
      Icons.explore_outlined => Icons.explore,
      Icons.chat_bubble_outline => Icons.chat_bubble,
      Icons.person_outline => Icons.person,
      _ => icon,
    };
  }
}

class _HomeTab {
  const _HomeTab(this.label, this.icon);

  final String label;
  final IconData icon;
}

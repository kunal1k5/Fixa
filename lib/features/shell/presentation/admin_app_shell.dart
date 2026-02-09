import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../admin/presentation/admin_dashboard_screen.dart';
import '../../admin/presentation/admin_repair_requests_screen.dart';
import '../../admin/presentation/admin_technicians_screen.dart';
import '../../profile/presentation/profile_screen.dart';

enum AdminAppTab { dashboard, requests, technicians, profile }

class AdminAppShell extends StatefulWidget {
  const AdminAppShell({this.initialTab = AdminAppTab.dashboard, super.key});

  final AdminAppTab initialTab;

  @override
  State<AdminAppShell> createState() => _AdminAppShellState();
}

class _AdminAppShellState extends State<AdminAppShell> {
  late int _currentIndex;

  late final List<Widget> _pages = <Widget>[
    const AdminDashboardScreen(),
    const AdminRepairRequestsScreen(),
    const AdminTechniciansScreen(),
    const ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab.index;
  }

  @override
  void didUpdateWidget(covariant AdminAppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialTab != widget.initialTab) {
      _currentIndex = widget.initialTab.index;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (int index) {
          if (index == _currentIndex) return;
          HapticFeedback.selectionClick();
          setState(() => _currentIndex = index);
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard_outlined),
            activeIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment_rounded),
            label: 'Repair Requests',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups_outlined),
            activeIcon: Icon(Icons.groups_rounded),
            label: 'Technicians',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline_rounded),
            activeIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

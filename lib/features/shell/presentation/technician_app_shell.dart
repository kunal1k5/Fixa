import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../technician/presentation/technician_jobs_screen.dart';
import '../../technician/presentation/technician_profile_screen.dart';
import '../../technician/presentation/technician_upload_screen.dart';

enum TechnicianAppTab { myJobs, upload, profile }

class TechnicianAppShell extends StatefulWidget {
  const TechnicianAppShell({
    this.initialTab = TechnicianAppTab.myJobs,
    super.key,
  });

  final TechnicianAppTab initialTab;

  @override
  State<TechnicianAppShell> createState() => _TechnicianAppShellState();
}

class _TechnicianAppShellState extends State<TechnicianAppShell> {
  late int _currentIndex;

  late final List<Widget> _pages = <Widget>[
    const TechnicianJobsScreen(),
    const TechnicianUploadScreen(),
    const TechnicianProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialTab.index;
  }

  @override
  void didUpdateWidget(covariant TechnicianAppShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialTab != widget.initialTab) {
      _currentIndex = widget.initialTab.index;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (int index) {
          if (index == _currentIndex) return;
          HapticFeedback.selectionClick();
          setState(() => _currentIndex = index);
        },
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment_rounded),
            label: 'My Jobs',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.upload_file_outlined),
            activeIcon: Icon(Icons.upload_file_rounded),
            label: 'Upload',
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

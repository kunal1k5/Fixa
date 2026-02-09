import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/fade_slide_in.dart';

enum TechnicianAppTab { assigned, history, profile }

class TechnicianAppShell extends StatefulWidget {
  const TechnicianAppShell({
    this.initialTab = TechnicianAppTab.assigned,
    super.key,
  });

  final TechnicianAppTab initialTab;

  @override
  State<TechnicianAppShell> createState() => _TechnicianAppShellState();
}

class _TechnicianAppShellState extends State<TechnicianAppShell> {
  late int _currentIndex;

  late final List<Widget> _pages = <Widget>[
    const _TechnicianAssignedPage(),
    const _TechnicianHistoryPage(),
    const _TechnicianProfilePage(),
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
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment_rounded),
            label: 'Assigned',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history_rounded),
            activeIcon: Icon(Icons.history),
            label: 'History',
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

class _TechnicianAssignedPage extends StatelessWidget {
  const _TechnicianAssignedPage();

  static const List<_TechTask> _tasks = <_TechTask>[
    _TechTask(
      device: 'iPhone 13',
      issue: 'Screen replacement',
      schedule: 'Pickup: 3:00 PM',
    ),
    _TechTask(
      device: 'Samsung S23',
      issue: 'Battery issue',
      schedule: 'Visit: 5:15 PM',
    ),
    _TechTask(
      device: 'OnePlus 11R',
      issue: 'Charging issue',
      schedule: 'Visit: 7:00 PM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        itemCount: _tasks.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                'Assigned Jobs',
                style: textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF132D63),
                  fontWeight: FontWeight.w800,
                ),
              ),
            );
          }

          final _TechTask item = _tasks[index - 1];
          return FadeSlideIn(
            delay: Duration(milliseconds: 60 + ((index - 1) * 65)),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                  boxShadow: AppShadows.cardSoft,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${item.device} · ${item.issue}',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.schedule,
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            child: const Text('Mark Done'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton(
                            onPressed: () {},
                            child: const Text('Start'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TechnicianHistoryPage extends StatelessWidget {
  const _TechnicianHistoryPage();

  static const List<_TechHistory> _history = <_TechHistory>[
    _TechHistory(
      device: 'iPhone 12',
      issue: 'Speaker repair',
      amount: 'Rs 1,800',
    ),
    _TechHistory(
      device: 'Redmi Note 12',
      issue: 'Charging repair',
      amount: 'Rs 1,200',
    ),
    _TechHistory(
      device: 'Galaxy S22',
      issue: 'Battery replacement',
      amount: 'Rs 2,100',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        itemCount: _history.length + 1,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                'Job History',
                style: textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF132D63),
                  fontWeight: FontWeight.w800,
                ),
              ),
            );
          }

          final _TechHistory item = _history[index - 1];
          return FadeSlideIn(
            delay: Duration(milliseconds: 50 + ((index - 1) * 50)),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                ),
                leading: const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                ),
                title: Text(
                  '${item.device} · ${item.issue}',
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  'Completed',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                trailing: Text(
                  item.amount,
                  style: textTheme.labelLarge?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TechnicianProfilePage extends StatelessWidget {
  const _TechnicianProfilePage();

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: <Widget>[
          Text(
            'Profile',
            style: textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF132D63),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              boxShadow: AppShadows.cardSoft,
            ),
            child: Row(
              children: <Widget>[
                CircleAvatar(
                  radius: 28,
                  backgroundColor: const Color(0x1A345DDE),
                  child: Text(
                    'T',
                    style: textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        'Technician User',
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'tech@fixa.app',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TechTask {
  const _TechTask({
    required this.device,
    required this.issue,
    required this.schedule,
  });

  final String device;
  final String issue;
  final String schedule;
}

class _TechHistory {
  const _TechHistory({
    required this.device,
    required this.issue,
    required this.amount,
  });

  final String device;
  final String issue;
  final String amount;
}

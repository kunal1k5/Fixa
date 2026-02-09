import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../core/widgets/pressable_scale.dart';

class TechnicianHomeScreen extends StatefulWidget {
  const TechnicianHomeScreen({super.key});

  @override
  State<TechnicianHomeScreen> createState() => _TechnicianHomeScreenState();
}

class _TechnicianHomeScreenState extends State<TechnicianHomeScreen> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = <Widget>[
      const _TechAssignedSection(),
      const _TechHistorySection(),
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('FIXA Technician')),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: KeyedSubtree(key: ValueKey<int>(_index), child: pages[_index]),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (int value) {
          HapticFeedback.selectionClick();
          setState(() => _index = value);
        },
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            label: 'Assigned',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_rounded),
            label: 'History',
          ),
        ],
      ),
    );
  }
}

class _TechAssignedSection extends StatelessWidget {
  const _TechAssignedSection();

  static const List<_AssignedTask> _tasks = <_AssignedTask>[
    _AssignedTask(
      device: 'Pixel 7 Pro',
      issue: 'Battery replacement',
      pickup: 'Pickup at 3:00 PM',
      note: 'Customer reports random shutdowns during calls.',
    ),
    _AssignedTask(
      device: 'iPhone 12',
      issue: 'Screen damage',
      pickup: 'Pickup at 5:15 PM',
      note: 'Front glass cracked near bottom-right corner.',
    ),
    _AssignedTask(
      device: 'OnePlus 11R',
      issue: 'Charging issue',
      pickup: 'Pickup at 7:00 PM',
      note: 'Fast charging not working with original adapter.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      itemBuilder: (BuildContext context, int index) {
        final _AssignedTask task = _tasks[index];

        return FadeSlideIn(
          delay: Duration(milliseconds: 60 + (index * 70)),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              boxShadow: AppShadows.cardSoft,
            ),
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '${task.device} · ${task.issue}',
                        style: textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF1B3A72),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x1A345DDE),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Assigned',
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  task.pickup,
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Notes: ${task.note}',
                  style: textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF6D7EA3),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: PressableScale(
                        child: OutlinedButton(
                          onPressed: () {},
                          child: const Text('Mark Done'),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: PressableScale(
                        hapticFeedback: true,
                        child: FilledButton(
                          onPressed: () {},
                          child: const Text('Start'),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.sm),
      itemCount: _tasks.length,
    );
  }
}

class _TechHistorySection extends StatelessWidget {
  const _TechHistorySection();

  static const List<_CompletedTask> _history = <_CompletedTask>[
    _CompletedTask(
      device: 'iPhone 12',
      issue: 'Speaker repair',
      amount: 'Rs 1,800',
      time: '2 days ago',
    ),
    _CompletedTask(
      device: 'Galaxy S22',
      issue: 'Battery replacement',
      amount: 'Rs 2,100',
      time: '3 days ago',
    ),
    _CompletedTask(
      device: 'Redmi Note 12',
      issue: 'Charging port',
      amount: 'Rs 1,200',
      time: '5 days ago',
    ),
    _CompletedTask(
      device: 'OnePlus 9',
      issue: 'Screen replacement',
      amount: 'Rs 4,700',
      time: '1 week ago',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(AppSpacing.md),
      itemBuilder: (BuildContext context, int index) {
        final _CompletedTask item = _history[index];
        return FadeSlideIn(
          delay: Duration(milliseconds: 40 + (index * 60)),
          child: ListTile(
            tileColor: Colors.white,
            leading: const Icon(
              Icons.check_circle_rounded,
              color: AppColors.primary,
            ),
            title: Text(
              '${item.device} · ${item.issue}',
              style: textTheme.titleSmall?.copyWith(
                color: const Color(0xFF1E376A),
                fontWeight: FontWeight.w700,
              ),
            ),
            subtitle: Text(
              'Completed · ${item.time}',
              style: textTheme.bodySmall?.copyWith(
                color: const Color(0xFF6D7EA3),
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
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: AppSpacing.xs),
      itemCount: _history.length,
    );
  }
}

class _AssignedTask {
  const _AssignedTask({
    required this.device,
    required this.issue,
    required this.pickup,
    required this.note,
  });

  final String device;
  final String issue;
  final String pickup;
  final String note;
}

class _CompletedTask {
  const _CompletedTask({
    required this.device,
    required this.issue,
    required this.amount,
    required this.time,
  });

  final String device;
  final String issue;
  final String amount;
  final String time;
}

import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/app_interactive_card.dart';
import 'admin_pricing_management_screen.dart';
import 'admin_repair_requests_screen.dart';
import 'admin_services_management_screen.dart';
import 'repair_request_details_screen.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  static const List<_MetricData> _metrics = <_MetricData>[
    _MetricData(
      icon: Icons.mark_email_unread_rounded,
      label: 'New Requests',
      value: '18',
    ),
    _MetricData(
      icon: Icons.build_circle_rounded,
      label: 'Ongoing Repairs',
      value: '46',
    ),
    _MetricData(
      icon: Icons.check_circle_rounded,
      label: 'Completed Today',
      value: '29',
    ),
    _MetricData(
      icon: Icons.currency_rupee_rounded,
      label: 'Today Revenue',
      value: 'Rs 84,500',
    ),
  ];

  static const List<_RequestData> _newRequests = <_RequestData>[
    _RequestData(
      customerName: 'Rahul Mehta',
      deviceModel: 'iPhone 13',
      issue: 'Screen damage',
      receivedAt: '10 mins ago',
    ),
    _RequestData(
      customerName: 'Neha Jain',
      deviceModel: 'Samsung S23',
      issue: 'Battery issue',
      receivedAt: '24 mins ago',
    ),
    _RequestData(
      customerName: 'Arjun Kapoor',
      deviceModel: 'OnePlus 11R',
      issue: 'Water damage',
      receivedAt: '42 mins ago',
    ),
  ];

  static const List<_OngoingRepairData> _activeRepairs = <_OngoingRepairData>[
    _OngoingRepairData(
      device: 'iPhone 12',
      status: 'Diagnosis completed',
      eta: 'ETA 5:20 PM',
    ),
    _OngoingRepairData(
      device: 'Redmi Note 12',
      status: 'Repair in progress',
      eta: 'ETA 6:05 PM',
    ),
    _OngoingRepairData(
      device: 'Samsung A54',
      status: 'Waiting for part',
      eta: 'ETA Tomorrow',
    ),
  ];

  bool _showLoading = true;
  Timer? _loadingTimer;

  @override
  void initState() {
    super.initState();
    _loadingTimer = Timer(const Duration(milliseconds: 420), () {
      if (!mounted) return;
      setState(() => _showLoading = false);
    });
  }

  @override
  void dispose() {
    _loadingTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: AdminHeader(
                  greeting: 'Welcome back',
                  subtitle: 'FIXA operations overview',
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: _SectionTitle(title: 'Key metrics'),
              ),
            ),
            if (_showLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: _MetricsSkeleton(),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate((
                    BuildContext context,
                    int index,
                  ) {
                    final _MetricData item = _metrics[index];
                    return MetricCard(
                      icon: item.icon,
                      label: item.label,
                      value: item.value,
                      delay: Duration(milliseconds: 50 + (index * 45)),
                    );
                  }, childCount: _metrics.length),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                ),
              ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: _SectionTitle(title: 'New repair requests'),
              ),
            ),
            if (_showLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: _ListSkeleton(count: 3),
                ),
              )
            else
              SliverList.separated(
                itemBuilder: (BuildContext context, int index) {
                  final _RequestData request = _newRequests[index];
                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      index == 0 ? 12 : 0,
                      20,
                      0,
                    ),
                    child: RepairRequestCard(
                      customerName: request.customerName,
                      deviceModel: request.deviceModel,
                      issue: request.issue,
                      receivedAt: request.receivedAt,
                      delay: Duration(milliseconds: 80 + (index * 55)),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const RepairRequestDetailsScreen(),
                          ),
                        );
                      },
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemCount: _newRequests.length,
              ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: _SectionTitle(title: 'Ongoing repairs'),
              ),
            ),
            if (_showLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: _ListSkeleton(count: 3, tileHeight: 72),
                ),
              )
            else
              SliverList.separated(
                itemBuilder: (BuildContext context, int index) {
                  final _OngoingRepairData row = _activeRepairs[index];
                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      index == 0 ? 12 : 0,
                      20,
                      0,
                    ),
                    child: _OngoingRepairCard(
                      device: row.device,
                      status: row.status,
                      eta: row.eta,
                      delay: Duration(milliseconds: 100 + (index * 55)),
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemCount: _activeRepairs.length,
              ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
                child: _SectionTitle(title: 'Quick actions'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: ActionCard(
                        icon: Icons.assignment_outlined,
                        label: 'Repair Requests',
                        delay: const Duration(milliseconds: 140),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const AdminRepairRequestsScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ActionCard(
                        icon: Icons.miscellaneous_services_outlined,
                        label: 'Services',
                        delay: const Duration(milliseconds: 200),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  const AdminServicesManagementScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ActionCard(
                        icon: Icons.currency_rupee_rounded,
                        label: 'Pricing',
                        delay: const Duration(milliseconds: 260),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  const AdminPricingManagementScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AdminHeader extends StatelessWidget {
  const AdminHeader({
    required this.greeting,
    required this.subtitle,
    super.key,
  });

  final String greeting;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                greeting,
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[AppColors.primary, AppColors.secondary],
            ),
            boxShadow: AppShadows.card,
          ),
          child: const Icon(
            Icons.admin_panel_settings_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
      ],
    );
  }
}

class MetricCard extends StatelessWidget {
  const MetricCard({
    required this.icon,
    required this.label,
    required this.value,
    this.delay = Duration.zero,
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppInteractiveCard(
      animated: true,
      delay: delay,
      borderRadius: BorderRadius.circular(AppSpacing.radius),
      shadows: AppShadows.card,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20),
          ),
          const Spacer(),
          Text(
            value,
            style: textTheme.headlineSmall?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class RepairRequestCard extends StatelessWidget {
  const RepairRequestCard({
    required this.customerName,
    required this.deviceModel,
    required this.issue,
    required this.receivedAt,
    required this.onTap,
    this.delay = Duration.zero,
    super.key,
  });

  final String customerName;
  final String deviceModel;
  final String issue;
  final String receivedAt;
  final VoidCallback onTap;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppInteractiveCard(
      onTap: onTap,
      animated: true,
      delay: delay,
      borderRadius: BorderRadius.circular(AppSpacing.radius),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  customerName,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                receivedAt,
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '$deviceModel | $issue',
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'View details',
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
    this.delay = Duration.zero,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppInteractiveCard(
      onTap: onTap,
      animated: true,
      delay: delay,
      border: Border.all(color: const Color(0xFFDCE6FA)),
      borderRadius: BorderRadius.circular(18),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, color: AppColors.primary, size: 22),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: textTheme.labelMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Text(
      title,
      style: textTheme.titleLarge?.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _MetricsSkeleton extends StatelessWidget {
  const _MetricsSkeleton();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 4,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemBuilder: (_, __) => const AppCardSkeleton(height: 120, radius: 20),
    );
  }
}

class _ListSkeleton extends StatelessWidget {
  const _ListSkeleton({required this.count, this.tileHeight = 110});

  final int count;
  final double tileHeight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List<Widget>.generate(count, (int index) {
        return Padding(
          padding: EdgeInsets.only(bottom: index == count - 1 ? 0 : 10),
          child: AppCardSkeleton(height: tileHeight),
        );
      }),
    );
  }
}

class _MetricData {
  const _MetricData({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

class _RequestData {
  const _RequestData({
    required this.customerName,
    required this.deviceModel,
    required this.issue,
    required this.receivedAt,
  });

  final String customerName;
  final String deviceModel;
  final String issue;
  final String receivedAt;
}

class _OngoingRepairData {
  const _OngoingRepairData({
    required this.device,
    required this.status,
    required this.eta,
  });

  final String device;
  final String status;
  final String eta;
}

class _OngoingRepairCard extends StatelessWidget {
  const _OngoingRepairCard({
    required this.device,
    required this.status,
    required this.eta,
    this.delay = Duration.zero,
  });

  final String device;
  final String status;
  final String eta;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return AppInteractiveCard(
      animated: true,
      delay: delay,
      border: Border.all(color: const Color(0xFFDDE6FA)),
      borderRadius: BorderRadius.circular(18),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.smartphone_rounded,
            color: AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              device,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              status,
              style: textTheme.labelSmall?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            eta,
            style: textTheme.labelSmall?.copyWith(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

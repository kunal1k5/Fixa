import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import 'admin_pricing_management_screen.dart';
import 'admin_repair_requests_screen.dart';
import 'admin_services_management_screen.dart';
import 'repair_request_details_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  static const List<_MetricData> _metrics = <_MetricData>[
    _MetricData(icon: Icons.mark_email_unread_rounded, label: 'New Requests', value: '18'),
    _MetricData(icon: Icons.build_circle_rounded, label: 'Ongoing Repairs', value: '46'),
    _MetricData(icon: Icons.check_circle_rounded, label: 'Completed Today', value: '29'),
    _MetricData(icon: Icons.currency_rupee_rounded, label: 'Today Revenue', value: 'Rs 84,500'),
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
    _OngoingRepairData(device: 'iPhone 12', status: 'Diagnosis completed', eta: 'ETA 5:20 PM'),
    _OngoingRepairData(device: 'Redmi Note 12', status: 'Repair in progress', eta: 'ETA 6:05 PM'),
    _OngoingRepairData(device: 'Samsung A54', status: 'Waiting for part', eta: 'ETA Tomorrow'),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: AdminHeader(
                  greeting: 'Welcome back',
                  subtitle: 'FIXA operations overview',
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: _SectionTitle(title: 'Key metrics'),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (BuildContext context, int index) {
                    final _MetricData item = _metrics[index];
                    return MetricCard(icon: item.icon, label: item.label, value: item.value);
                  },
                  childCount: _metrics.length,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: _SectionTitle(title: 'New repair requests'),
              ),
            ),
            SliverList.separated(
              itemBuilder: (BuildContext context, int index) {
                final _RequestData request = _newRequests[index];
                return Padding(
                  padding: EdgeInsets.fromLTRB(20, index == 0 ? 12 : 0, 20, 0),
                  child: RepairRequestCard(
                    customerName: request.customerName,
                    deviceModel: request.deviceModel,
                    issue: request.issue,
                    receivedAt: request.receivedAt,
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
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: _SectionTitle(title: 'Ongoing repairs'),
              ),
            ),
            SliverList.separated(
              itemBuilder: (BuildContext context, int index) {
                final _OngoingRepairData row = _activeRepairs[index];
                return Padding(
                  padding: EdgeInsets.fromLTRB(20, index == 0 ? 12 : 0, 20, 0),
                  child: _OngoingRepairCard(
                    device: row.device,
                    status: row.status,
                    eta: row.eta,
                  ),
                );
              },
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemCount: _activeRepairs.length,
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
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
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const AdminServicesManagementScreen(),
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
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const AdminPricingManagementScreen(),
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
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[AppColors.primary, AppColors.secondary],
            ),
            boxShadow: AppShadows.card,
          ),
          child: const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 28),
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
    super.key,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0x1A345DDE),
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
    super.key,
  });

  final String customerName;
  final String deviceModel;
  final String issue;
  final String receivedAt;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: AppShadows.cardSoft,
          ),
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
                      color: const Color(0xFF7D8EB1),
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
                    color: const Color(0x1A345DDE),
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
        ),
      ),
    );
  }
}

class ActionCard extends StatelessWidget {
  const ActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFDCE6FA)),
            boxShadow: AppShadows.cardSoft,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: AppColors.primary, size: 22),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: textTheme.labelMedium?.copyWith(
                  color: const Color(0xFF24447D),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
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

class _MetricData {
  const _MetricData({required this.icon, required this.label, required this.value});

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
  });

  final String device;
  final String status;
  final String eta;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.smartphone_rounded, color: AppColors.primary, size: 20),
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
              color: const Color(0x1A345DDE),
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
              color: const Color(0xFF7383A5),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/fade_slide_in.dart';
import 'repair_request_details_screen.dart';

enum AdminRequestFilter { newRequest, assigned, inProgress, completed }

class AdminRepairRequestsScreen extends StatefulWidget {
  const AdminRepairRequestsScreen({super.key});

  @override
  State<AdminRepairRequestsScreen> createState() =>
      _AdminRepairRequestsScreenState();
}

class _AdminRepairRequestsScreenState extends State<AdminRepairRequestsScreen> {
  AdminRequestFilter _filter = AdminRequestFilter.newRequest;

  static const List<_AdminRequestItem> _requests = <_AdminRequestItem>[
    _AdminRequestItem(
      customerName: 'Rahul Mehta',
      deviceModel: 'iPhone 13',
      issue: 'Screen damage',
      status: AdminRequestFilter.newRequest,
      updatedAt: '10 mins ago',
    ),
    _AdminRequestItem(
      customerName: 'Neha Jain',
      deviceModel: 'Samsung S23',
      issue: 'Battery issue',
      status: AdminRequestFilter.assigned,
      updatedAt: '22 mins ago',
    ),
    _AdminRequestItem(
      customerName: 'Arjun Kapoor',
      deviceModel: 'OnePlus 11R',
      issue: 'Water damage',
      status: AdminRequestFilter.inProgress,
      updatedAt: '45 mins ago',
    ),
    _AdminRequestItem(
      customerName: 'Priya Sharma',
      deviceModel: 'Redmi Note 13',
      issue: 'Charging issue',
      status: AdminRequestFilter.completed,
      updatedAt: 'Today, 1:40 PM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<_AdminRequestItem> visible = _requests
        .where((e) => e.status == _filter)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                child: Text(
                  'Repair Requests',
                  style: textTheme.headlineSmall?.copyWith(
                    color: const Color(0xFF132D63),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: SegmentedButton<AdminRequestFilter>(
                  segments: const <ButtonSegment<AdminRequestFilter>>[
                    ButtonSegment<AdminRequestFilter>(
                      value: AdminRequestFilter.newRequest,
                      label: Text('New'),
                    ),
                    ButtonSegment<AdminRequestFilter>(
                      value: AdminRequestFilter.assigned,
                      label: Text('Assigned'),
                    ),
                    ButtonSegment<AdminRequestFilter>(
                      value: AdminRequestFilter.inProgress,
                      label: Text('In Progress'),
                    ),
                    ButtonSegment<AdminRequestFilter>(
                      value: AdminRequestFilter.completed,
                      label: Text('Completed'),
                    ),
                  ],
                  selected: <AdminRequestFilter>{_filter},
                  onSelectionChanged: (Set<AdminRequestFilter> selected) {
                    setState(() => _filter = selected.first);
                  },
                ),
              ),
            ),
            if (visible.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(
                    'No requests in this state',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              )
            else
              SliverList.separated(
                itemCount: visible.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (BuildContext context, int index) {
                  final _AdminRequestItem item = visible[index];
                  return FadeSlideIn(
                    delay: Duration(milliseconds: 60 + (index * 60)),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        20,
                        index == 0 ? 16 : 0,
                        20,
                        0,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSm,
                          ),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) =>
                                    const RepairRequestDetailsScreen(),
                              ),
                            );
                          },
                          child: Ink(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusSm,
                              ),
                              boxShadow: AppShadows.cardSoft,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Row(
                                  children: <Widget>[
                                    Expanded(
                                      child: Text(
                                        item.customerName,
                                        style: textTheme.titleMedium?.copyWith(
                                          color: AppColors.textPrimary,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    _StatusChip(status: item.status),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${item.deviceModel} · ${item.issue}',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  item.updatedAt,
                                  style: textTheme.labelMedium?.copyWith(
                                    color: const Color(0xFF7B8EB3),
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final AdminRequestFilter status;

  @override
  Widget build(BuildContext context) {
    final String label = switch (status) {
      AdminRequestFilter.newRequest => 'New',
      AdminRequestFilter.assigned => 'Assigned',
      AdminRequestFilter.inProgress => 'In Progress',
      AdminRequestFilter.completed => 'Completed',
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0x1A345DDE),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AdminRequestItem {
  const _AdminRequestItem({
    required this.customerName,
    required this.deviceModel,
    required this.issue,
    required this.status,
    required this.updatedAt,
  });

  final String customerName;
  final String deviceModel;
  final String issue;
  final AdminRequestFilter status;
  final String updatedAt;
}

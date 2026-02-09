import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_interactive_card.dart';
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
  bool _showLoading = true;
  Timer? _loadingTimer;

  static const List<_AdminRequestItem> _requests = <_AdminRequestItem>[
    _AdminRequestItem(
      requestId: 'FIXA-RP-2026-0142',
      customerName: 'Rahul Mehta',
      contactMasked: '+91 98XXXXXX21',
      deviceModel: 'iPhone 13',
      issue: 'Screen damage',
      status: AdminRequestFilter.newRequest,
      updatedAt: '10 mins ago',
    ),
    _AdminRequestItem(
      requestId: 'FIXA-RP-2026-0141',
      customerName: 'Neha Jain',
      contactMasked: '+91 98XXXXXX85',
      deviceModel: 'Samsung S23',
      issue: 'Battery issue',
      status: AdminRequestFilter.assigned,
      updatedAt: '22 mins ago',
    ),
    _AdminRequestItem(
      requestId: 'FIXA-RP-2026-0140',
      customerName: 'Arjun Kapoor',
      contactMasked: '+91 98XXXXXX54',
      deviceModel: 'OnePlus 11R',
      issue: 'Water damage',
      status: AdminRequestFilter.inProgress,
      updatedAt: '45 mins ago',
    ),
    _AdminRequestItem(
      requestId: 'FIXA-RP-2026-0137',
      customerName: 'Priya Sharma',
      contactMasked: '+91 98XXXXXX77',
      deviceModel: 'Redmi Note 13',
      issue: 'Charging issue',
      status: AdminRequestFilter.completed,
      updatedAt: 'Today, 1:40 PM',
    ),
  ];

  RequestStatus _mapStatus(AdminRequestFilter status) {
    switch (status) {
      case AdminRequestFilter.newRequest:
        return RequestStatus.newRequest;
      case AdminRequestFilter.assigned:
        return RequestStatus.assigned;
      case AdminRequestFilter.inProgress:
        return RequestStatus.repairing;
      case AdminRequestFilter.completed:
        return RequestStatus.completed;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadingTimer = Timer(const Duration(milliseconds: 360), () {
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
                    color: AppColors.textPrimary,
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
            if (_showLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: _RequestsSkeleton(),
                ),
              )
            else if (visible.isEmpty)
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
                  return Padding(
                    padding: EdgeInsets.fromLTRB(
                      20,
                      index == 0 ? 16 : 0,
                      20,
                      0,
                    ),
                    child: AppInteractiveCard(
                      animated: true,
                      delay: Duration(milliseconds: 60 + (index * 60)),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => RepairRequestDetailsScreen(
                              requestId: item.requestId,
                              customerName: item.customerName,
                              contactMasked: item.contactMasked,
                              device: item.deviceModel,
                              issue: item.issue,
                              initialStatus: _mapStatus(item.status),
                            ),
                          ),
                        );
                      },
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
                            '${item.deviceModel} | ${item.issue}',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.requestId,
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.updatedAt,
                            style: textTheme.labelMedium?.copyWith(
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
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
    required this.requestId,
    required this.customerName,
    required this.contactMasked,
    required this.deviceModel,
    required this.issue,
    required this.status,
    required this.updatedAt,
  });

  final String requestId;
  final String customerName;
  final String contactMasked;
  final String deviceModel;
  final String issue;
  final AdminRequestFilter status;
  final String updatedAt;
}

class _RequestsSkeleton extends StatelessWidget {
  const _RequestsSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List<Widget>.generate(3, (int index) {
        return Padding(
          padding: EdgeInsets.only(bottom: index == 2 ? 0 : 10),
          child: const AppCardSkeleton(height: 112),
        );
      }),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/spacing_constants.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/fade_slide_in.dart';

import 'repair_details_screen.dart';

enum RepairListFilter { ongoing, completed }

enum RepairStatus { newRequest, repairing, ready, completed }

class RepairListItem {
  const RepairListItem({
    required this.id,
    required this.device,
    required this.issue,
    required this.status,
    required this.timeLabel,
  });

  final String id;
  final String device;
  final String issue;
  final RepairStatus status;
  final String timeLabel;
}

class RepairsListScreen extends StatefulWidget {
  const RepairsListScreen({super.key});

  @override
  State<RepairsListScreen> createState() => _RepairsListScreenState();
}

class _RepairsListScreenState extends State<RepairsListScreen> {
  RepairListFilter _filter = RepairListFilter.ongoing;
  bool _showLoading = true;
  Timer? _loadingTimer;

  static const List<RepairListItem> _ongoingRepairs = <RepairListItem>[
    RepairListItem(
      id: 'FIXA-RP-2026-0142',
      device: 'iPhone 13',
      issue: 'Screen damage and touch lag',
      status: RepairStatus.repairing,
      timeLabel: 'ETA: Today, 7:30 PM',
    ),
    RepairListItem(
      id: 'FIXA-RP-2026-0139',
      device: 'Samsung S23',
      issue: 'Battery drains quickly',
      status: RepairStatus.ready,
      timeLabel: 'Ready for delivery',
    ),
    RepairListItem(
      id: 'FIXA-RP-2026-0137',
      device: 'OnePlus 11R',
      issue: 'Charging issue',
      status: RepairStatus.newRequest,
      timeLabel: 'ETA: Tomorrow, 11:00 AM',
    ),
  ];

  static const List<RepairListItem> _completedRepairs = <RepairListItem>[
    RepairListItem(
      id: 'FIXA-RP-2026-0120',
      device: 'Redmi Note 12',
      issue: 'Speaker issue',
      status: RepairStatus.completed,
      timeLabel: 'Completed on Feb 07, 2026',
    ),
    RepairListItem(
      id: 'FIXA-RP-2026-0111',
      device: 'iPhone 12',
      issue: 'Battery replacement',
      status: RepairStatus.completed,
      timeLabel: 'Completed on Feb 04, 2026',
    ),
  ];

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
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<RepairListItem> items = _filter == RepairListFilter.ongoing
        ? _ongoingRepairs
        : _completedRepairs;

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
                  'My Orders',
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
                child: SegmentedButton<RepairListFilter>(
                  segments: const <ButtonSegment<RepairListFilter>>[
                    ButtonSegment<RepairListFilter>(
                      value: RepairListFilter.ongoing,
                      label: Text('Ongoing'),
                    ),
                    ButtonSegment<RepairListFilter>(
                      value: RepairListFilter.completed,
                      label: Text('Completed'),
                    ),
                  ],
                  selected: <RepairListFilter>{_filter},
                  onSelectionChanged: (Set<RepairListFilter> selected) {
                    setState(() => _filter = selected.first);
                  },
                  style: ButtonStyle(
                    shape: WidgetStatePropertyAll<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (_showLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: _RepairsSkeletonList(),
                ),
              )
            else if (items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: _EmptyRepairsState(filter: _filter),
              )
            else
              SliverList.separated(
                itemCount: items.length,
                itemBuilder: (BuildContext context, int index) {
                  final RepairListItem item = items[index];
                  return FadeSlideIn(
                    delay: Duration(milliseconds: 60 + (index * 60)),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        20,
                        index == 0 ? 16 : 0,
                        20,
                        0,
                      ),
                      child: RepairListCard(
                        item: item,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => RepairDetailsScreen(item: item),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 10),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class RepairListCard extends StatelessWidget {
  const RepairListCard({required this.item, required this.onTap, super.key});

  final RepairListItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x12102B7A),
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      item.device,
                      style: textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF1B3A72),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  _StatusBadge(status: item.status),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                item.issue,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF5F6E8E),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: <Widget>[
                  Text(
                    item.timeLabel,
                    style: textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF7788AB),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'View details',
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RepairsSkeletonList extends StatelessWidget {
  const _RepairsSkeletonList();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List<Widget>.generate(3, (int index) {
        return Padding(
          padding: EdgeInsets.only(bottom: index == 2 ? 0 : 10),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              boxShadow: AppShadows.cardSoft,
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(child: ShimmerBox(height: 16, width: 120)),
                    SizedBox(width: 12),
                    ShimmerBox(height: 24, width: 74, radius: 999),
                  ],
                ),
                SizedBox(height: 10),
                ShimmerBox(height: 14),
                SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    ShimmerBox(height: 12, width: 110),
                    Spacer(),
                    ShimmerBox(height: 12, width: 72),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final RepairStatus status;

  @override
  Widget build(BuildContext context) {
    late final String label;
    late final Color bg;
    late final Color fg;

    switch (status) {
      case RepairStatus.newRequest:
        label = 'New';
        bg = const Color(0x1A5A7EEA);
        fg = const Color(0xFF355DDE);
      case RepairStatus.repairing:
        label = 'Repairing';
        bg = const Color(0x1A4C79F1);
        fg = const Color(0xFF2F63E6);
      case RepairStatus.ready:
        label = 'Ready';
        bg = const Color(0x1A3D8AD8);
        fg = const Color(0xFF2F5FB7);
      case RepairStatus.completed:
        label = 'Completed';
        bg = const Color(0x1A4D6FCC);
        fg = const Color(0xFF3556A8);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: fg,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _EmptyRepairsState extends StatelessWidget {
  const _EmptyRepairsState({required this.filter});

  final RepairListFilter filter;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final String title = filter == RepairListFilter.ongoing
        ? 'No ongoing repairs yet'
        : 'No completed repairs yet';
    // TEMP PLACEHOLDER MEDIA - WILL BE REPLACED
    const emptyStateMediaUrl =
        'https://images.pexels.com/photos/57690/pexels-photo-57690.jpeg?auto=compress&cs=tinysrgb&w=900';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 120,
                height: 80,
                child: Stack(
                  children: <Widget>[
                    Positioned.fill(
                      child: Image.network(
                        emptyStateMediaUrl,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;
                          return const AppShimmer(
                            child: ColoredBox(color: Color(0xFFE9EFFD)),
                          );
                        },
                        errorBuilder: (_, __, ___) =>
                            Container(color: const Color(0xFFE9EFFD)),
                      ),
                    ),
                    const Positioned.fill(
                      child: ColoredBox(color: Color(0x55345DDE)),
                    ),
                    const Center(
                      child: Icon(
                        Icons.build_circle_outlined,
                        color: Colors.white,
                        size: 34,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: textTheme.titleMedium?.copyWith(
                color: const Color(0xFF233C70),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/pressable_scale.dart';
import 'admin_assign_technician_screen.dart';

enum RequestStatus {
  newRequest,
  assigned,
  diagnosisCompleted,
  repairing,
  readyForDelivery,
  completed,
}

class RepairRequestDetailsScreen extends StatefulWidget {
  const RepairRequestDetailsScreen({
    this.requestId = 'FIXA-RP-2026-0142',
    this.customerName = 'Rahul Mehta',
    this.contactMasked = '+91 98XXXXXX21',
    this.device = 'Apple iPhone 13',
    this.issue = 'Screen damage and touch response lag',
    this.initialStatus = RequestStatus.newRequest,
    super.key,
  });

  final String requestId;
  final String customerName;
  final String contactMasked;
  final String device;
  final String issue;
  final RequestStatus initialStatus;

  @override
  State<RepairRequestDetailsScreen> createState() =>
      _RepairRequestDetailsScreenState();
}

class _RepairRequestDetailsScreenState
    extends State<RepairRequestDetailsScreen> {
  static const List<_MediaItemData> _media = <_MediaItemData>[
    _MediaItemData.image(
      thumbnailUrl:
          'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=900',
    ),
    _MediaItemData.image(
      thumbnailUrl:
          'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?w=900',
    ),
    _MediaItemData.video(
      thumbnailUrl:
          'https://images.unsplash.com/photo-1517336714739-489689fd1ca8?w=900',
      durationLabel: '00:19',
    ),
    _MediaItemData.image(
      thumbnailUrl:
          'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=900',
    ),
  ];

  static const List<_IssueConfidence> _detectedIssues = <_IssueConfidence>[
    _IssueConfidence(issue: 'Screen damage', confidence: 'High'),
    _IssueConfidence(issue: 'Touch lag', confidence: 'Medium'),
  ];

  late RequestStatus _selectedStatus;
  String _assignedTechnician = 'Not assigned';

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.initialStatus;
  }

  String _statusLabel(RequestStatus status) {
    switch (status) {
      case RequestStatus.newRequest:
        return 'New';
      case RequestStatus.assigned:
        return 'Assigned';
      case RequestStatus.diagnosisCompleted:
        return 'Diagnosis';
      case RequestStatus.repairing:
        return 'Repairing';
      case RequestStatus.readyForDelivery:
        return 'Ready';
      case RequestStatus.completed:
        return 'Completed';
    }
  }

  Future<void> _openAssignTechnician() async {
    final String? selected = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (_) => AdminAssignTechnicianScreen(
          requestId: widget.requestId,
          deviceModel: widget.device,
        ),
      ),
    );

    if (selected == null || !mounted) return;
    setState(() {
      _assignedTechnician = selected;
      _selectedStatus = RequestStatus.assigned;
    });
  }

  void _updateStatus() {
    HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Status updated to ${_statusLabel(_selectedStatus)} (UI placeholder).',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        title: const Text('Repair Request Details'),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: _StatusBadge(label: _statusLabel(_selectedStatus)),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          children: <Widget>[
            _SummaryCard(
              requestId: widget.requestId,
              customerName: widget.customerName,
              contactMasked: widget.contactMasked,
              device: widget.device,
              issue: widget.issue,
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Uploaded media'),
            const SizedBox(height: 10),
            SizedBox(
              height: 130,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _media.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (BuildContext context, int index) {
                  return _MediaThumbnail(item: _media[index]);
                },
              ),
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'AI detection summary'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: const Color(0xFFDDE6FA)),
              ),
              child: Column(
                children: _detectedIssues
                    .map((_IssueConfidence issue) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          children: <Widget>[
                            const Icon(
                              Icons.auto_awesome_rounded,
                              color: AppColors.primary,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                issue.issue,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Text(
                              '${issue.confidence} confidence',
                              style: textTheme.labelMedium?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      );
                    })
                    .toList(growable: false),
              ),
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Assign technician'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                boxShadow: AppShadows.cardSoft,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _assignedTechnician,
                          style: textTheme.titleSmall?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Assign a technician to start operations',
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: _openAssignTechnician,
                    child: const Text('Assign'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Update repair status'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                boxShadow: AppShadows.cardSoft,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: RequestStatus.values
                        .map((RequestStatus status) {
                          final bool isActive = status == _selectedStatus;
                          return ChoiceChip(
                            label: Text(_statusLabel(status)),
                            selected: isActive,
                            onSelected: (_) {
                              setState(() => _selectedStatus = status);
                            },
                          );
                        })
                        .toList(growable: false),
                  ),
                  const SizedBox(height: 12),
                  PressableScale(
                    hapticFeedback: true,
                    child: FilledButton(
                      onPressed: _updateStatus,
                      child: const Text('Update Status'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Repair estimate'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: const Color(0xFFDDE6FA)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Estimated repair cost',
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rs 1,500 - Rs 1,800',
                    style: textTheme.headlineSmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Final confirmation after inspection',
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
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.requestId,
    required this.customerName,
    required this.contactMasked,
    required this.device,
    required this.issue,
  });

  final String requestId;
  final String customerName;
  final String contactMasked;
  final String device;
  final String issue;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            requestId,
            style: textTheme.labelMedium?.copyWith(
              color: const Color(0xFF7D8FB2),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: _InfoTile(label: 'Customer', value: customerName),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InfoTile(label: 'Contact', value: contactMasked),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: _InfoTile(label: 'Device', value: device),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _InfoTile(label: 'Issue', value: issue),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8FF),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: textTheme.labelSmall?.copyWith(
              color: const Color(0xFF7E8EAF),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium?.copyWith(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _MediaThumbnail extends StatelessWidget {
  const _MediaThumbnail({required this.item});

  final _MediaItemData item;

  Future<void> _openImage(BuildContext context) async {
    await showDialog<void>(
      context: context,
      builder: (_) => Dialog.fullscreen(
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: Container(
                color: Colors.black,
                alignment: Alignment.center,
                child: Image.network(item.thumbnailUrl, fit: BoxFit.contain),
              ),
            ),
            Positioned(
              top: 18,
              left: 14,
              child: IconButton.filledTonal(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.close_rounded),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openVideoPreview(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => Container(
        margin: const EdgeInsets.all(14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Video preview',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: <Widget>[
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.network(item.thumbnailUrl, fit: BoxFit.cover),
                  ),
                  const Positioned.fill(
                    child: ColoredBox(color: Color(0x550C1A3D)),
                  ),
                  const Positioned.fill(
                    child: Center(
                      child: Icon(
                        Icons.play_circle_fill_rounded,
                        size: 52,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            const Text('UI-only player placeholder.'),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (item.type == _MediaType.image) {
            _openImage(context);
          } else {
            _openVideoPreview(context);
          }
        },
        child: Ink(
          width: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white,
            boxShadow: AppShadows.cardSoft,
          ),
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(item.thumbnailUrl, fit: BoxFit.cover),
                ),
              ),
              if (item.type == _MediaType.video)
                const Positioned.fill(
                  child: ColoredBox(color: Color(0x550C1A3D)),
                ),
              if (item.type == _MediaType.video)
                const Center(
                  child: Icon(
                    Icons.play_circle_fill_rounded,
                    color: Colors.white,
                    size: 42,
                  ),
                ),
              if (item.type == _MediaType.video)
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xCC132D63),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      item.durationLabel ?? '00:00',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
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

class _IssueConfidence {
  const _IssueConfidence({required this.issue, required this.confidence});

  final String issue;
  final String confidence;
}

enum _MediaType { image, video }

class _MediaItemData {
  const _MediaItemData.image({required this.thumbnailUrl})
    : type = _MediaType.image,
      durationLabel = null;

  const _MediaItemData.video({
    required this.thumbnailUrl,
    required this.durationLabel,
  }) : type = _MediaType.video;

  final _MediaType type;
  final String thumbnailUrl;
  final String? durationLabel;
}

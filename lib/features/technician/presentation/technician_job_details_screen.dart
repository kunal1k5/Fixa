import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/pressable_scale.dart';
import 'technician_upload_screen.dart';

enum TechnicianJobStatus {
  assigned,
  pickedUp,
  diagnosisCompleted,
  repairing,
  completed,
}

class TechnicianJob {
  const TechnicianJob({
    required this.id,
    required this.customerName,
    required this.deviceModel,
    required this.issue,
    required this.scheduledAt,
    required this.status,
  });

  final String id;
  final String customerName;
  final String deviceModel;
  final String issue;
  final String scheduledAt;
  final TechnicianJobStatus status;
}

class TechnicianJobDetailsScreen extends StatefulWidget {
  const TechnicianJobDetailsScreen({required this.job, super.key});

  final TechnicianJob job;

  @override
  State<TechnicianJobDetailsScreen> createState() =>
      _TechnicianJobDetailsScreenState();
}

class _TechnicianJobDetailsScreenState
    extends State<TechnicianJobDetailsScreen> {
  static const List<_CustomerMedia> _customerMedia = <_CustomerMedia>[
    _CustomerMedia.image(
      url: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=900',
    ),
    _CustomerMedia.image(
      url: 'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?w=900',
    ),
    _CustomerMedia.video(
      url: 'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=900',
      duration: '00:16',
    ),
  ];

  late TechnicianJobStatus _selectedStatus;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.job.status;
  }

  String _statusLabel(TechnicianJobStatus status) {
    switch (status) {
      case TechnicianJobStatus.assigned:
        return 'Assigned';
      case TechnicianJobStatus.pickedUp:
        return 'Picked Up';
      case TechnicianJobStatus.diagnosisCompleted:
        return 'Diagnosis';
      case TechnicianJobStatus.repairing:
        return 'Repairing';
      case TechnicianJobStatus.completed:
        return 'Completed';
    }
  }

  void _updateStatus() {
    HapticFeedback.selectionClick();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Job status updated to ${_statusLabel(_selectedStatus)} (UI placeholder).',
        ),
      ),
    );
  }

  Future<void> _openImagePreview(String url) async {
    await showDialog<void>(
      context: context,
      builder: (_) => Dialog.fullscreen(
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: Container(
                color: Colors.black,
                alignment: Alignment.center,
                child: Image.network(url, fit: BoxFit.contain),
              ),
            ),
            Positioned(
              top: 16,
              left: 12,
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

  Future<void> _openVideoPreview(String url, String duration) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        margin: const EdgeInsets.all(14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Text(
              'Customer video',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: <Widget>[
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.network(url, fit: BoxFit.cover),
                  ),
                  const Positioned.fill(
                    child: ColoredBox(color: Color(0x550C1A3D)),
                  ),
                  const Positioned.fill(
                    child: Center(
                      child: Icon(
                        Icons.play_circle_fill_rounded,
                        size: 54,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text('Duration $duration  |  UI preview only'),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final TechnicianJob job = widget.job;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Job Details')),
      body: SafeArea(
        top: false,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          children: <Widget>[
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
                  Text(
                    job.id,
                    style: textTheme.labelMedium?.copyWith(
                      color: const Color(0xFF7B8EB3),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${job.deviceModel} | ${job.issue}',
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Customer ${job.customerName}',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Schedule ${job.scheduledAt}',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Update status'),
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
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: TechnicianJobStatus.values
                        .map((TechnicianJobStatus status) {
                          return ChoiceChip(
                            label: Text(_statusLabel(status)),
                            selected: _selectedStatus == status,
                            onSelected: (_) =>
                                setState(() => _selectedStatus = status),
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
            const _SectionTitle(title: 'Customer media'),
            const SizedBox(height: 10),
            SizedBox(
              height: 124,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: _customerMedia.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, int index) {
                  final _CustomerMedia media = _customerMedia[index];
                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(14),
                      onTap: () {
                        if (media.type == _MediaType.image) {
                          _openImagePreview(media.url);
                        } else {
                          _openVideoPreview(media.url, media.duration!);
                        }
                      },
                      child: Ink(
                        width: 132,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: AppShadows.cardSoft,
                        ),
                        child: Stack(
                          children: <Widget>[
                            Positioned.fill(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(14),
                                child: Image.network(
                                  media.url,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            if (media.type == _MediaType.video)
                              const Positioned.fill(
                                child: ColoredBox(color: Color(0x550C1A3D)),
                              ),
                            if (media.type == _MediaType.video)
                              const Center(
                                child: Icon(
                                  Icons.play_circle_fill_rounded,
                                  color: Colors.white,
                                  size: 40,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 18),
            const _SectionTitle(title: 'Upload repair media'),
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
                  const Expanded(
                    child: Text(
                      'Add repair progress photos/videos for QA and customer updates.',
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              TechnicianUploadScreen(prefilledJobId: job.id),
                        ),
                      );
                    },
                    child: const Text('Open Upload'),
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

enum _MediaType { image, video }

class _CustomerMedia {
  const _CustomerMedia.image({required this.url})
    : type = _MediaType.image,
      duration = null;
  const _CustomerMedia.video({required this.url, required this.duration})
    : type = _MediaType.video;

  final _MediaType type;
  final String url;
  final String? duration;
}

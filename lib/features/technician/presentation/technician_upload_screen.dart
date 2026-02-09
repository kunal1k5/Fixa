import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/pressable_scale.dart';

class TechnicianUploadScreen extends StatefulWidget {
  const TechnicianUploadScreen({this.prefilledJobId, super.key});

  final String? prefilledJobId;

  @override
  State<TechnicianUploadScreen> createState() => _TechnicianUploadScreenState();
}

class _TechnicianUploadScreenState extends State<TechnicianUploadScreen> {
  static const List<String> _imagePlaceholders = <String>[
    'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=900',
    'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?w=900',
    'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=900',
  ];

  static const List<String> _videoPlaceholders = <String>[
    'https://images.unsplash.com/photo-1517336714739-489689fd1ca8?w=900',
    'https://images.unsplash.com/photo-1587614382346-4ec70e388b28?w=900',
  ];

  final List<_UploadedMedia> _uploads = <_UploadedMedia>[
    const _UploadedMedia(
      id: 'seed_image_1',
      type: _MediaType.image,
      previewUrl:
          'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?w=900',
    ),
  ];

  final TextEditingController _jobIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _jobIdController.text = widget.prefilledJobId ?? '';
  }

  @override
  void dispose() {
    _jobIdController.dispose();
    super.dispose();
  }

  void _addImage() {
    HapticFeedback.selectionClick();
    final int next = _uploads.length + 1;
    setState(() {
      _uploads.add(
        _UploadedMedia(
          id: 'image_$next',
          type: _MediaType.image,
          previewUrl: _imagePlaceholders[next % _imagePlaceholders.length],
        ),
      );
    });
  }

  void _addVideo() {
    HapticFeedback.selectionClick();
    final int next = _uploads.length + 1;
    setState(() {
      _uploads.add(
        _UploadedMedia(
          id: 'video_$next',
          type: _MediaType.video,
          previewUrl: _videoPlaceholders[next % _videoPlaceholders.length],
        ),
      );
    });
  }

  void _removeMedia(String id) {
    setState(() => _uploads.removeWhere((item) => item.id == id));
  }

  void _submitUploads() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Uploads submitted (UI placeholder).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final bool canSubmit = _jobIdController.text.trim().isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
                children: <Widget>[
                  Text(
                    'Upload',
                    style: textTheme.headlineSmall?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Upload repair images/videos for QA and customer updates.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _jobIdController,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Job ID',
                      hintText: 'e.g. FIXA-RP-2026-0142',
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _UploadActionCard(
                          icon: Icons.add_a_photo_rounded,
                          label: 'Add Image',
                          onTap: _addImage,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _UploadActionCard(
                          icon: Icons.videocam_rounded,
                          label: 'Add Video',
                          onTap: _addVideo,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  if (_uploads.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSm,
                        ),
                        border: Border.all(color: const Color(0xFFDDE6FA)),
                      ),
                      child: Text(
                        'No uploads yet. Add media to continue.',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _uploads.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1.12,
                          ),
                      itemBuilder: (BuildContext context, int index) {
                        final _UploadedMedia media = _uploads[index];
                        return Container(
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
                                    media.previewUrl,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              if (media.type == _MediaType.video)
                                const Positioned.fill(
                                  child: ColoredBox(color: Color(0x550C1A3D)),
                                ),
                              if (media.type == _MediaType.video)
                                const Positioned.fill(
                                  child: Center(
                                    child: Icon(
                                      Icons.play_circle_fill_rounded,
                                      color: Colors.white,
                                      size: 42,
                                    ),
                                  ),
                                ),
                              Positioned(
                                right: 6,
                                top: 6,
                                child: IconButton.filledTonal(
                                  onPressed: () => _removeMedia(media.id),
                                  icon: const Icon(Icons.close_rounded),
                                  iconSize: 16,
                                  style: IconButton.styleFrom(
                                    minimumSize: const Size(28, 28),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: PressableScale(
                hapticFeedback: true,
                child: FilledButton(
                  onPressed: canSubmit ? _submitUploads : null,
                  child: const Text('Upload Progress'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UploadActionCard extends StatelessWidget {
  const _UploadActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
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
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            border: Border.all(color: const Color(0xFFDDE6FA)),
          ),
          child: Row(
            children: <Widget>[
              Icon(icon, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                label,
                style: textTheme.titleSmall?.copyWith(
                  color: AppColors.textPrimary,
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

enum _MediaType { image, video }

class _UploadedMedia {
  const _UploadedMedia({
    required this.id,
    required this.type,
    required this.previewUrl,
  });

  final String id;
  final _MediaType type;
  final String previewUrl;
}

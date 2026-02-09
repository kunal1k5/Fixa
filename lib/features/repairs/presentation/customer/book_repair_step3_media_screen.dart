import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'book_repair_step4_review_screen.dart';

class BookRepairStep3MediaScreen extends StatefulWidget {
  const BookRepairStep3MediaScreen({
    required this.deviceName,
    required this.selectedIssues,
    super.key,
  });

  final String deviceName;
  final List<String> selectedIssues;

  @override
  State<BookRepairStep3MediaScreen> createState() => _BookRepairStep3MediaScreenState();
}

class _BookRepairStep3MediaScreenState extends State<BookRepairStep3MediaScreen> {
  // TEMP PLACEHOLDER MEDIA – WILL BE REPLACED
  static const List<String> _photoPlaceholders = <String>[
    'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?auto=format&fit=crop&w=900&q=80',
    'https://images.pexels.com/photos/607812/pexels-photo-607812.jpeg?auto=compress&cs=tinysrgb&w=900',
    'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=900&q=80',
  ];
  static const List<String> _videoPosterPlaceholders = <String>[
    'https://images.pexels.com/photos/1275229/pexels-photo-1275229.jpeg?auto=compress&cs=tinysrgb&w=900',
    'https://images.unsplash.com/photo-1580910051074-3eb694886505?auto=format&fit=crop&w=900&q=80',
  ];

  final List<_MediaPreview> _media = <_MediaPreview>[
    _MediaPreview(
      id: 'seed-front-image',
      kind: _MediaKind.image,
      label: 'Phone front damage',
      thumbnailUrl: _photoPlaceholders[0],
    ),
    _MediaPreview(
      id: 'seed-back-image',
      kind: _MediaKind.image,
      label: 'Phone back damage',
      thumbnailUrl: _photoPlaceholders[1],
    ),
  ];

  String _nextPhotoUrl() => _photoPlaceholders[_media.length % _photoPlaceholders.length];
  String _nextVideoPosterUrl() =>
      _videoPosterPlaceholders[_media.length % _videoPosterPlaceholders.length];

  void _addMedia(_MediaKind kind) {
    HapticFeedback.lightImpact();
    final int next = _media.length + 1;
    setState(() {
      _media.add(
        _MediaPreview(
          id: '${kind.name}-$next',
          kind: kind,
          label: kind == _MediaKind.image ? 'Photo $next' : 'Video $next',
          thumbnailUrl: kind == _MediaKind.image ? _nextPhotoUrl() : _nextVideoPosterUrl(),
        ),
      );
    });
  }

  void _removeMedia(String id) {
    setState(() => _media.removeWhere((item) => item.id == id));
  }

  void _replaceMedia(_MediaPreview preview) {
    HapticFeedback.selectionClick();
    setState(() {
      final int i = _media.indexWhere((m) => m.id == preview.id);
      if (i == -1) return;
      _media[i] = _MediaPreview(
        id: preview.id,
        kind: preview.kind,
        label: '${preview.label} (updated)',
        thumbnailUrl:
            preview.kind == _MediaKind.image ? _nextPhotoUrl() : _nextVideoPosterUrl(),
      );
    });
  }

  void _onContinue() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookRepairStep4ReviewScreen(
          deviceName: widget.deviceName,
          selectedIssues: widget.selectedIssues,
          mediaCount: _media.length,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFF),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const _StepHeader(step: 3, totalSteps: 4),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                children: <Widget>[
                  Text(
                    'Add photos or video (optional)',
                    style: textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF132D63),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'This helps us diagnose faster',
                    style: textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5E6C8B),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _UploadActionCard(
                          icon: Icons.add_a_photo_rounded,
                          label: 'Add photo',
                          onTap: () => _addMedia(_MediaKind.image),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _UploadActionCard(
                          icon: Icons.videocam_rounded,
                          label: 'Add video',
                          onTap: () => _addMedia(_MediaKind.video),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  if (_media.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFDDE6FA)),
                      ),
                      child: Row(
                        children: <Widget>[
                          // TEMP PLACEHOLDER MEDIA – WILL BE REPLACED
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: SizedBox(
                              width: 70,
                              height: 46,
                              child: Image.network(
                                'https://images.pexels.com/photos/607812/pexels-photo-607812.jpeg?auto=compress&cs=tinysrgb&w=900',
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, progress) {
                                  if (progress == null) return child;
                                  return Container(color: const Color(0xFFE9EFFD));
                                },
                                errorBuilder: (_, __, ___) =>
                                    Container(color: const Color(0xFFE9EFFD)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'No media added yet. You can continue without media.',
                              style:
                                  textTheme.bodyMedium?.copyWith(color: const Color(0xFF6A7A9B)),
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _media.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.2,
                      ),
                      itemBuilder: (_, index) {
                        final _MediaPreview item = _media[index];
                        return _MediaPreviewCard(
                          preview: item,
                          onRemove: () => _removeMedia(item.id),
                          onReplace: () => _replaceMedia(item),
                        );
                      },
                    ),
                ],
              ),
            ),
            _PrimaryCtaBar(
              label: 'Continue',
              enabled: true,
              onPressed: _onContinue,
            ),
          ],
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.step, required this.totalSteps});

  final int step;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Step $step of $totalSteps',
            style: textTheme.labelLarge?.copyWith(
              color: const Color(0xFF345DDE),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: step / totalSteps,
              minHeight: 8,
              backgroundColor: const Color(0xFFDCE5FB),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF345DDE)),
            ),
          ),
        ],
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
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFFDDE6FA)),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x12102B7A), blurRadius: 10, offset: Offset(0, 5)),
            ],
          ),
          child: Row(
            children: <Widget>[
              Icon(icon, color: const Color(0xFF345DDE)),
              const SizedBox(width: 8),
              Text(
                label,
                style: textTheme.labelLarge?.copyWith(
                  color: const Color(0xFF223F75),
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

class _MediaPreviewCard extends StatelessWidget {
  const _MediaPreviewCard({
    required this.preview,
    required this.onRemove,
    required this.onReplace,
  });

  final _MediaPreview preview;
  final VoidCallback onRemove;
  final VoidCallback onReplace;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            height: 72,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Stack(
                children: <Widget>[
                  Positioned.fill(
                    child: Image.network(
                      preview.thumbnailUrl,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, progress) {
                        if (progress == null) return child;
                        return Container(color: const Color(0xFFE9EFFD));
                      },
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFFE9EFFD),
                        alignment: Alignment.center,
                        child: const Icon(Icons.broken_image_rounded, color: Color(0xFF7B8CAD)),
                      ),
                    ),
                  ),
                  if (preview.kind == _MediaKind.video)
                    Positioned.fill(
                      child: Container(
                        color: const Color(0x550C1A3D),
                        child: const Center(
                          child: Icon(
                            Icons.play_circle_fill_rounded,
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            preview.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.labelLarge?.copyWith(
              color: const Color(0xFF223F75),
              fontWeight: FontWeight.w700,
            ),
          ),
          const Spacer(),
          Row(
            children: <Widget>[
              TextButton(
                onPressed: onReplace,
                child: const Text('Replace'),
              ),
              const Spacer(),
              IconButton(
                onPressed: onRemove,
                icon: const Icon(Icons.delete_outline_rounded),
                color: const Color(0xFF7A8DB5),
                splashRadius: 18,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrimaryCtaBar extends StatelessWidget {
  const _PrimaryCtaBar({
    required this.label,
    required this.enabled,
    required this.onPressed,
  });

  final String label;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: enabled ? 1 : 0.55,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(20),
            child: Ink(
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: <Color>[Color(0xFF2F63E6), Color(0xFF547BEE)],
                ),
                boxShadow: const <BoxShadow>[
                  BoxShadow(color: Color(0x332F63E6), blurRadius: 14, offset: Offset(0, 7)),
                ],
              ),
              child: Center(
                child: Text(
                  label,
                  style: textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _MediaKind { image, video }

class _MediaPreview {
  const _MediaPreview({
    required this.id,
    required this.kind,
    required this.label,
    required this.thumbnailUrl,
  });

  final String id;
  final _MediaKind kind;
  final String label;
  final String thumbnailUrl;
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../chat/presentation/chat_screen.dart';
import 'repairs_list_screen.dart';

class RepairDetailsScreen extends StatelessWidget {
  const RepairDetailsScreen({required this.item, super.key});

  final RepairListItem item;

  static const List<_TimelineStep> _timeline = <_TimelineStep>[
    _TimelineStep('Request received', 'Completed'),
    _TimelineStep('Device picked up', 'Completed'),
    _TimelineStep('Diagnosis completed', 'Completed'),
    _TimelineStep('Repair in progress', 'Current'),
    _TimelineStep('Ready for delivery', 'Upcoming'),
  ];

  static const List<_MediaItem> _media = <_MediaItem>[
    // TEMP PLACEHOLDER MEDIA - WILL BE REPLACED
    _MediaItem.image(
      'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?auto=format&fit=crop&w=900&q=80',
    ),
    _MediaItem.image(
      'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=900&q=80',
    ),
    _MediaItem.image(
      'https://images.pexels.com/photos/607812/pexels-photo-607812.jpeg?auto=compress&cs=tinysrgb&w=900',
    ),
    _MediaItem.image(
      'https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=900',
    ),
    _MediaItem.video(
      thumbnailUrl:
          'https://images.pexels.com/photos/1275229/pexels-photo-1275229.jpeg?auto=compress&cs=tinysrgb&w=900',
      videoUrl:
          'https://videos.pexels.com/video-files/4496268/4496268-sd_640_360_25fps.mp4',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(
      Theme.of(context).textTheme,
    );
    final bool needsApproval = item.status == RepairStatus.ready;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFF),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Order Details',
          style: textTheme.titleLarge?.copyWith(
            color: const Color(0xFF132D63),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: _DeviceSummaryCard(item: item),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: _SectionTitle(title: 'Status timeline'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: _StatusTimeline(steps: _timeline),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: _SectionTitle(title: 'ETA & cost'),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: _EtaCostCard(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: _SectionTitle(title: 'Media preview'),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 128,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _media.length,
                  itemBuilder: (_, index) {
                    return _MediaThumbnail(item: _media[index]);
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                child: _PrimaryActionButton(
                  label: needsApproval ? 'Approve repair' : 'Chat with support',
                  onTap: () {
                    if (needsApproval) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Repair approval action placeholder.'),
                        ),
                      );
                      return;
                    }
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const ChatScreen(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeviceSummaryCard extends StatelessWidget {
  const _DeviceSummaryCard({required this.item});

  final RepairListItem item;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(
      Theme.of(context).textTheme,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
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
          Text(
            item.device,
            style: textTheme.titleLarge?.copyWith(
              color: const Color(0xFF173A7C),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.issue,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF5F6E8E),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Repair ID: ${item.id}',
            style: textTheme.bodySmall?.copyWith(
              color: const Color(0xFF7C8CAD),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusTimeline extends StatelessWidget {
  const _StatusTimeline({required this.steps});

  final List<_TimelineStep> steps;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Column(
        children: List<Widget>.generate(steps.length, (int index) {
          final _TimelineStep step = steps[index];
          final bool isLast = index == steps.length - 1;
          return _TimelineRow(step: step, isLast: isLast);
        }),
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.step, required this.isLast});

  final _TimelineStep step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(
      Theme.of(context).textTheme,
    );

    late final Color dot;
    late final Color text;
    switch (step.state) {
      case 'Completed':
        dot = const Color(0xFF3F71EA);
        text = const Color(0xFF234387);
      case 'Current':
        dot = const Color(0xFF345DDE);
        text = const Color(0xFF173A7C);
      default:
        dot = const Color(0xFFC6D3F4);
        text = const Color(0xFF8A99B8);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          width: 20,
          child: Column(
            children: <Widget>[
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(color: dot, shape: BoxShape.circle),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 34,
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  color: const Color(0xFFDCE4FA),
                ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text(
              step.label,
              style: textTheme.bodyMedium?.copyWith(
                color: text,
                fontWeight: step.state == 'Current'
                    ? FontWeight.w800
                    : FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _EtaCostCard extends StatelessWidget {
  const _EtaCostCard();

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(
      Theme.of(context).textTheme,
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(
                Icons.schedule_rounded,
                color: Color(0xFF345DDE),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                'Estimated completion: Today, 7:30 PM',
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF2B4477),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              const Icon(
                Icons.currency_rupee_rounded,
                color: Color(0xFF345DDE),
                size: 18,
              ),
              const SizedBox(width: 8),
              Text(
                'Estimated cost: Rs 1,650',
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF2B4477),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Final amount after inspection',
              style: textTheme.bodySmall?.copyWith(
                color: const Color(0xFF7A8CAD),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MediaThumbnail extends StatelessWidget {
  const _MediaThumbnail({required this.item});

  final _MediaItem item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (item.type == _MediaType.image) {
            showDialog<void>(
              context: context,
              builder: (_) => Dialog.fullscreen(
                child: Stack(
                  children: <Widget>[
                    Positioned.fill(
                      child: InteractiveViewer(
                        child: Container(
                          color: Colors.black,
                          alignment: Alignment.center,
                          child: Image.network(
                            item.thumbnailUrl,
                            fit: BoxFit.contain,
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return const Center(
                                child: CircularProgressIndicator(),
                              );
                            },
                            errorBuilder: (_, __, ___) => const Center(
                              child: Icon(
                                Icons.broken_image_rounded,
                                color: Colors.white,
                                size: 56,
                              ),
                            ),
                          ),
                        ),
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
          } else {
            showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.transparent,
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
                      'Inspection video preview',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: <Widget>[
                          AspectRatio(
                            aspectRatio: 16 / 9,
                            child: Image.network(
                              item.thumbnailUrl,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, progress) {
                                if (progress == null) return child;
                                return Container(
                                  color: const Color(0xFFE9EFFD),
                                );
                              },
                              errorBuilder: (_, __, ___) =>
                                  Container(color: const Color(0xFFE9EFFD)),
                            ),
                          ),
                          const Positioned.fill(
                            child: ColoredBox(color: Color(0x550C1A3D)),
                          ),
                          const Positioned.fill(
                            child: Center(
                              child: Icon(
                                Icons.play_circle_fill_rounded,
                                color: Colors.white,
                                size: 52,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'UI-only player placeholder.\nSource: ${item.videoUrl}',
                      style: const TextStyle(
                        color: Color(0xFF5F6E8E),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }
        },
        child: Ink(
          width: 130,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white,
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x12102B7A),
                blurRadius: 10,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.network(
                    item.thumbnailUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(color: const Color(0xFFE9EFFD));
                    },
                    errorBuilder: (_, __, ___) => Container(
                      color: const Color(0xFFE9EFFD),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.broken_image_rounded,
                        color: Color(0xFF7A8DB5),
                      ),
                    ),
                  ),
                ),
              ),
              if (item.type == _MediaType.video)
                const Center(
                  child: Icon(
                    Icons.play_circle_fill_rounded,
                    color: Colors.white,
                    size: 42,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PrimaryActionButton extends StatelessWidget {
  const _PrimaryActionButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(
      Theme.of(context).textTheme,
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Ink(
          height: 56,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: <Color>[Color(0xFF2F63E6), Color(0xFF547BEE)],
            ),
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
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(
      Theme.of(context).textTheme,
    );

    return Text(
      title,
      style: textTheme.titleLarge?.copyWith(
        color: const Color(0xFF132D63),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _TimelineStep {
  const _TimelineStep(this.label, this.state);

  final String label;
  final String state;
}

enum _MediaType { image, video }

class _MediaItem {
  const _MediaItem.image(this.thumbnailUrl)
    : type = _MediaType.image,
      videoUrl = null;
  const _MediaItem.video({required this.thumbnailUrl, required this.videoUrl})
    : type = _MediaType.video;

  final String thumbnailUrl;
  final String? videoUrl;
  final _MediaType type;
}

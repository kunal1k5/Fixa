import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RepairRequestDetailsScreen extends StatelessWidget {
  const RepairRequestDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<MediaItemData> mediaItems = <MediaItemData>[
      const MediaItemData.image(
        thumbnailUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=900',
      ),
      const MediaItemData.image(
        thumbnailUrl: 'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?w=900',
      ),
      const MediaItemData.video(
        thumbnailUrl: 'https://images.unsplash.com/photo-1517336714739-489689fd1ca8?w=900',
        durationLabel: '00:19',
      ),
      const MediaItemData.image(
        thumbnailUrl: 'https://images.unsplash.com/photo-1580910051074-3eb694886505?w=900',
      ),
    ];

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[Color(0xFFF9FBFF), Color(0xFFF2F6FF), Color(0xFFEAF0FF)],
          ),
        ),
        child: SafeArea(
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: <Widget>[
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: RequestHeader(
                    status: RequestStatus.newRequest,
                    onBackTap: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      }
                    },
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
                  child: const SummaryCard(
                    customerName: 'Rahul Mehta',
                    contactMasked: '+91 98XXXXXX21',
                    device: 'Apple iPhone 13',
                    issue: 'Screen damage and touch response lag',
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: _SectionTitle(title: 'Uploaded media'),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: MediaGallery(items: mediaItems),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: _SectionTitle(title: 'AI detection summary'),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  child: const _AiSummaryCard(),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                  child: _SectionTitle(title: 'Repair estimate'),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 90),
                  child: const EstimateCard(
                    costRange: 'Rs 1,500 - Rs 1,800',
                    completionTime: 'Today, 7:30 PM',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const ActionButtons(
        primaryLabel: 'Accept Request',
      ),
    );
  }
}

class RequestHeader extends StatelessWidget {
  const RequestHeader({
    required this.status,
    required this.onBackTap,
    super.key,
  });

  final RequestStatus status;
  final VoidCallback onBackTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Row(
      children: <Widget>[
        IconButton.filledTonal(
          onPressed: onBackTap,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'Repair Request Details',
            style: textTheme.titleLarge?.copyWith(
              color: const Color(0xFF132D63),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        _StatusBadge(status: status),
      ],
    );
  }
}

class SummaryCard extends StatelessWidget {
  const SummaryCard({
    required this.customerName,
    required this.contactMasked,
    required this.device,
    required this.issue,
    super.key,
  });

  final String customerName;
  final String contactMasked;
  final String device;
  final String issue;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x14102B7A), blurRadius: 16, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: _InfoTile(
                  label: 'Customer',
                  value: customerName,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoTile(
                  label: 'Contact',
                  value: contactMasked,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: _InfoTile(
                  label: 'Device',
                  value: device,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoTile(
                  label: 'Issue summary',
                  value: issue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Last updated 5 mins ago',
              style: textTheme.bodySmall?.copyWith(
                color: const Color(0xFF7B8BAC),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MediaGallery extends StatelessWidget {
  const MediaGallery({required this.items, super.key});

  final List<MediaItemData> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 130,
      child: ListView.separated(
        physics: const BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index) {
          return MediaThumbnail(item: items[index]);
        },
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: items.length,
      ),
    );
  }
}

class MediaThumbnail extends StatelessWidget {
  const MediaThumbnail({required this.item, super.key});

  final MediaItemData item;

  void _openImageViewer(BuildContext context, String url) {
    showDialog<void>(
      context: context,
      builder: (_) {
        return Dialog.fullscreen(
          child: Stack(
            children: <Widget>[
              InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: Container(
                  color: Colors.black,
                  alignment: Alignment.center,
                  child: Image.network(
                    url,
                    fit: BoxFit.contain,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (_, __, ___) {
                      return const Center(
                        child: Icon(Icons.broken_image_rounded, color: Colors.white, size: 56),
                      );
                    },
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
        );
      },
    );
  }

  void _openVideoModal(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) {
        final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

        return Container(
          margin: const EdgeInsets.all(14),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Video preview',
                style: textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF173A7C),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Center(
                  child: Icon(Icons.play_circle_fill_rounded, size: 60, color: Color(0xFF355DDE)),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'UI-only placeholder for video player.',
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF5F6E8E),
                ),
              ),
              const SizedBox(height: 14),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          if (item.type == MediaType.image) {
            _openImageViewer(context, item.thumbnailUrl);
          } else {
            _openVideoModal(context);
          }
        },
        child: Ink(
          width: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white,
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x14102B7A), blurRadius: 10, offset: Offset(0, 5)),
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
                      return Container(
                        color: const Color(0xFFF1F5FF),
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(strokeWidth: 2.2),
                      );
                    },
                    errorBuilder: (_, __, ___) {
                      return Container(
                        color: const Color(0xFFF1F5FF),
                        alignment: Alignment.center,
                        child: const Icon(Icons.broken_image_rounded, color: Color(0xFF7A8DB5)),
                      );
                    },
                  ),
                ),
              ),
              if (item.type == MediaType.video)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: const Color(0x550C1A3D),
                    ),
                    child: const Center(
                      child: Icon(Icons.play_circle_fill_rounded, color: Colors.white, size: 42),
                    ),
                  ),
                ),
              if (item.type == MediaType.video)
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xCC132D63),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      item.durationLabel ?? '00:00',
                      style: GoogleFonts.inter(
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

class EstimateCard extends StatelessWidget {
  const EstimateCard({
    required this.costRange,
    required this.completionTime,
    super.key,
  });

  final String costRange;
  final String completionTime;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x14102B7A), blurRadius: 14, offset: Offset(0, 7)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.currency_rupee_rounded, color: Color(0xFF355DDE), size: 20),
              const SizedBox(width: 8),
              Text(
                costRange,
                style: textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF1A3A78),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              const Icon(Icons.schedule_rounded, color: Color(0xFF355DDE), size: 20),
              const SizedBox(width: 8),
              Text(
                completionTime,
                style: textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF2B4477),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Final confirmation after inspection',
            style: textTheme.bodySmall?.copyWith(
              color: const Color(0xFF7A8CAD),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class ActionButtons extends StatelessWidget {
  const ActionButtons({
    required this.primaryLabel,
    super.key,
  });

  final String primaryLabel;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () {
                // Placeholder primary action.
              },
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
                    primaryLabel,
                    style: textTheme.titleMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          TextButton(
            onPressed: () {
              // Placeholder secondary action.
            },
            child: Text(
              'Edit details',
              style: textTheme.labelLarge?.copyWith(
                color: const Color(0xFF345DDE),
                fontWeight: FontWeight.w600,
              ),
            ),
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
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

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
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF1E376A),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _AiSummaryCard extends StatelessWidget {
  const _AiSummaryCard();

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDDE5FA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.auto_awesome_rounded, color: Color(0xFF355DDE), size: 18),
              const SizedBox(width: 6),
              Text(
                'Screen damage, touch lag',
                style: textTheme.bodyLarge?.copyWith(
                  color: const Color(0xFF1F3A72),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Confidence: High',
            style: textTheme.labelMedium?.copyWith(
              color: const Color(0xFF60759F),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final RequestStatus status;

  @override
  Widget build(BuildContext context) {
    final String label;
    switch (status) {
      case RequestStatus.newRequest:
        label = 'New';
      case RequestStatus.ongoing:
        label = 'Ongoing';
      case RequestStatus.completed:
        label = 'Completed';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0x1A345DDE),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          color: const Color(0xFF345DDE),
          fontSize: 12,
          fontWeight: FontWeight.w700,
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
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Text(
      title,
      style: textTheme.titleLarge?.copyWith(
        color: const Color(0xFF132D63),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

enum RequestStatus { newRequest, ongoing, completed }

enum MediaType { image, video }

class MediaItemData {
  const MediaItemData.image({required this.thumbnailUrl})
      : type = MediaType.image,
        durationLabel = null;

  const MediaItemData.video({required this.thumbnailUrl, required this.durationLabel})
      : type = MediaType.video;

  final MediaType type;
  final String thumbnailUrl;
  final String? durationLabel;
}

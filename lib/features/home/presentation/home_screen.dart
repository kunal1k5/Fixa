import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';
import '../../../core/widgets/app_shimmer.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../core/widgets/pressable_scale.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    this.showAppBar = true,
    this.onBookRepairTap,
    this.onTrackRepairTap,
    this.onIssueTap,
    this.onActiveRepairTap,
    this.onBrandTap,
    super.key,
  });

  final bool showAppBar;
  final VoidCallback? onBookRepairTap;
  final VoidCallback? onTrackRepairTap;
  final VoidCallback? onIssueTap;
  final VoidCallback? onActiveRepairTap;
  final VoidCallback? onBrandTap;

  static const List<_BrandVisualData> _brands = <_BrandVisualData>[
    _BrandVisualData(
      name: 'Apple',
      imageUrl:
          'https://images.unsplash.com/photo-1592286602882-4c5d185f7b17?auto=format&fit=crop&w=700&q=80',
    ),
    _BrandVisualData(
      name: 'Samsung',
      imageUrl:
          'https://images.unsplash.com/photo-1587614298171-a2e6f1e62337?auto=format&fit=crop&w=700&q=80',
    ),
    _BrandVisualData(
      name: 'Xiaomi',
      imageUrl:
          'https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=700',
    ),
    _BrandVisualData(
      name: 'OnePlus',
      imageUrl:
          'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=700&q=80',
    ),
    _BrandVisualData(
      name: 'Vivo',
      imageUrl:
          'https://images.pexels.com/photos/607812/pexels-photo-607812.jpeg?auto=compress&cs=tinysrgb&w=700',
    ),
  ];

  static const List<_IssueVisualData> _issues = <_IssueVisualData>[
    _IssueVisualData(
      label: 'Screen damage',
      icon: Icons.phone_android_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1598327105666-5b89351aff97?auto=format&fit=crop&w=500&q=80',
    ),
    _IssueVisualData(
      label: 'Battery issue',
      icon: Icons.battery_alert_rounded,
      imageUrl:
          'https://images.pexels.com/photos/163117/phone-old-year-built-1955-battery-163117.jpeg?auto=compress&cs=tinysrgb&w=500',
    ),
    _IssueVisualData(
      label: 'Charging issue',
      icon: Icons.bolt_rounded,
      imageUrl:
          'https://images.unsplash.com/photo-1585386959984-a4155224a1a3?auto=format&fit=crop&w=500&q=80',
    ),
    _IssueVisualData(
      label: 'Speaker issue',
      icon: Icons.volume_up_rounded,
      imageUrl:
          'https://images.pexels.com/photos/1092644/pexels-photo-1092644.jpeg?auto=compress&cs=tinysrgb&w=500',
    ),
  ];

  bool _dummyHasActiveRepair() => true;

  @override
  Widget build(BuildContext context) {
    final bool hasActiveRepair = _dummyHasActiveRepair();
    final TextTheme textTheme = Theme.of(context).textTheme;

    final VoidCallback openBookRepair =
        onBookRepairTap ?? () => context.go('/repairs/create');
    final VoidCallback openRepairs =
        onTrackRepairTap ?? () => context.go('/repairs/my');
    final VoidCallback openIssueFlow =
        onIssueTap ?? () => context.go('/repairs/create');
    final VoidCallback openActiveRepair =
        onActiveRepairTap ?? () => context.go('/repairs/my');
    final VoidCallback openBrandSelection = onBrandTap ?? openBookRepair;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: showAppBar
          ? AppBar(
              backgroundColor: Colors.transparent,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              titleSpacing: 20,
              title: Row(
                children: <Widget>[
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: <Color>[AppColors.primary, AppColors.secondary],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.build_circle_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'FIXA',
                    style: textTheme.titleLarge?.copyWith(
                      color: const Color(0xFF18356E),
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                    ),
                  ),
                ],
              ),
              actions: <Widget>[
                IconButton.filledTonal(
                  onPressed: () {
                    // Placeholder notification action.
                  },
                  icon: const Icon(Icons.notifications_none_rounded),
                ),
                const SizedBox(width: 12),
              ],
            )
          : null,
      body: SafeArea(
        top: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                child: FadeSlideIn(
                  child: HeroCarousel(
                    onBookRepairTap: openBookRepair,
                    onTrackRepairTap: openRepairs,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: _SectionTitle(title: 'Select your phone'),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 138,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _brands.length,
                  itemBuilder: (BuildContext context, int index) {
                    final _BrandVisualData item = _brands[index];
                    return FadeSlideIn(
                      delay: Duration(milliseconds: 70 + (index * 50)),
                      child: BrandCard(
                        name: item.name,
                        imageUrl: item.imageUrl,
                        onTap: openBrandSelection,
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                child: _SectionTitle(title: 'Common issues'),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 132,
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _issues.length,
                  itemBuilder: (BuildContext context, int index) {
                    final _IssueVisualData issue = _issues[index];
                    return FadeSlideIn(
                      delay: Duration(milliseconds: 90 + (index * 45)),
                      child: IssueCard(
                        icon: issue.icon,
                        label: issue.label,
                        imageUrl: issue.imageUrl,
                        onTap: openIssueFlow,
                      ),
                    );
                  },
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
                child: _SectionTitle(title: 'Why FIXA'),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                child: Column(
                  children: <Widget>[
                    const FadeSlideIn(
                      delay: Duration(milliseconds: 80),
                      child: TrustBadge(
                        icon: Icons.verified_user_rounded,
                        text: 'Free diagnosis',
                      ),
                    ),
                    SizedBox(height: 10),
                    const FadeSlideIn(
                      delay: Duration(milliseconds: 130),
                      child: TrustBadge(
                        icon: Icons.receipt_long_rounded,
                        text: 'Transparent pricing',
                      ),
                    ),
                    SizedBox(height: 10),
                    const FadeSlideIn(
                      delay: Duration(milliseconds: 180),
                      child: TrustBadge(
                        icon: Icons.security_rounded,
                        text: 'Secure handling',
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (hasActiveRepair)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                  child: _SectionTitle(title: 'Active repair'),
                ),
              ),
            if (hasActiveRepair)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
                  child: FadeSlideIn(
                    delay: const Duration(milliseconds: 110),
                    child: ActiveRepairCard(
                      deviceName: 'iPhone 12',
                      status: 'Repairing',
                      eta: 'ETA: Today, 7:30 PM',
                      onTap: openActiveRepair,
                    ),
                  ),
                ),
              )
            else
              const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class HeroCarousel extends StatefulWidget {
  const HeroCarousel({
    required this.onBookRepairTap,
    required this.onTrackRepairTap,
    super.key,
  });

  final VoidCallback onBookRepairTap;
  final VoidCallback onTrackRepairTap;

  static const List<_HeroSlideData> _slides = <_HeroSlideData>[
    _HeroSlideData(
      title: 'Screen broken? We\'ve got you covered',
      subtitle: 'Pickup, repair, and delivery with professional care.',
      imageUrl:
          'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?auto=format&fit=crop&w=1400&q=80',
    ),
    _HeroSlideData(
      title: 'Battery issues fixed same day',
      subtitle: 'Fast replacement support for most popular phone models.',
      imageUrl:
          'https://images.unsplash.com/photo-1545239351-1141bd82e8a6?auto=format&fit=crop&w=1400&q=80',
    ),
    _HeroSlideData(
      title: 'Trusted repairs by FIXA experts',
      subtitle: 'Transparent pricing and secure handling from start to finish.',
      imageUrl:
          'https://images.pexels.com/photos/3825586/pexels-photo-3825586.jpeg?auto=compress&cs=tinysrgb&w=1400',
    ),
  ];

  @override
  State<HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<HeroCarousel> {
  late final PageController _pageController;
  Timer? _timer;
  int _activeIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!mounted || !_pageController.hasClients) return;
      final int nextPage = (_activeIndex + 1) % HeroCarousel._slides.length;
      _pageController.animateToPage(
        nextPage,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        SizedBox(
          height: 266,
          child: PageView.builder(
            controller: _pageController,
            itemCount: HeroCarousel._slides.length,
            onPageChanged: (int index) {
              setState(() => _activeIndex = index);
            },
            itemBuilder: (BuildContext context, int index) {
              final _HeroSlideData slide = HeroCarousel._slides[index];
              return _HeroSlideCard(
                slide: slide,
                onBookRepairTap: widget.onBookRepairTap,
                onTrackRepairTap: widget.onTrackRepairTap,
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List<Widget>.generate(HeroCarousel._slides.length, (
            int index,
          ) {
            final bool isActive = _activeIndex == index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 18 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : const Color(0xFFC9D5F3),
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _HeroSlideCard extends StatelessWidget {
  const _HeroSlideCard({
    required this.slide,
    required this.onBookRepairTap,
    required this.onTrackRepairTap,
  });

  final _HeroSlideData slide;
  final VoidCallback onBookRepairTap;
  final VoidCallback onTrackRepairTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    // TEMP PLACEHOLDER MEDIA - WILL BE REPLACED
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 1.6, sigmaY: 1.6),
              child: Image.network(
                slide.imageUrl,
                fit: BoxFit.cover,
                loadingBuilder:
                    (
                      BuildContext context,
                      Widget child,
                      ImageChunkEvent? progress,
                    ) {
                      if (progress == null) return child;
                      return const AppShimmer(
                        child: ColoredBox(color: Color(0xFFD3DEFC)),
                      );
                    },
                errorBuilder: (_, __, ___) =>
                    Container(color: const Color(0xFFD3DEFC)),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    const Color(0xFF1A3781).withValues(alpha: 0.86),
                    AppColors.primary.withValues(alpha: 0.74),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  slide.title,
                  style: textTheme.headlineSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  slide.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodyMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.92),
                    height: 1.35,
                  ),
                ),
                const Spacer(),
                PressableScale(
                  hapticFeedback: true,
                  child: FilledButton(
                    onPressed: onBookRepairTap,
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF1D3F8E),
                      elevation: 0,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSm,
                        ),
                      ),
                    ),
                    child: const Text('Book a Repair'),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: onTrackRepairTap,
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.only(top: 8),
                    ),
                    child: Text(
                      'Track my repair',
                      style: textTheme.labelLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BrandCard extends StatelessWidget {
  const BrandCard({
    required this.name,
    required this.imageUrl,
    required this.onTap,
    super.key,
  });

  final String name;
  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        child: Ink(
          width: 124,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            border: Border.all(color: const Color(0xFFDDE6FA)),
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
              Expanded(
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppSpacing.radiusSm),
                    topRight: Radius.circular(AppSpacing.radiusSm),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: <Widget>[
                      // TEMP PLACEHOLDER MEDIA - WILL BE REPLACED
                      Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder:
                            (
                              BuildContext context,
                              Widget child,
                              ImageChunkEvent? progress,
                            ) {
                              if (progress == null) return child;
                              return const AppShimmer(
                                child: ColoredBox(color: Color(0xFFE9EFFD)),
                              );
                            },
                        errorBuilder: (_, __, ___) =>
                            Container(color: const Color(0xFFE9EFFD)),
                      ),
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: <Color>[
                                Colors.transparent,
                                const Color(0xFF0D2258).withValues(alpha: 0.36),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: const Color(0xFF1F3A72),
                    fontWeight: FontWeight.w700,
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

class IssueCard extends StatelessWidget {
  const IssueCard({
    required this.icon,
    required this.label,
    required this.imageUrl,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final String imageUrl;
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
          width: 154,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            border: Border.all(color: const Color(0xFFDDE6FA)),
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
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        loadingBuilder:
                            (
                              BuildContext context,
                              Widget child,
                              ImageChunkEvent? progress,
                            ) {
                              if (progress == null) return child;
                              return const AppShimmer(
                                child: ColoredBox(color: Color(0xFFE9EFFD)),
                              );
                            },
                        errorBuilder: (_, __, ___) => Container(
                          color: const Color(0xFFE9EFFD),
                          child: const Icon(
                            Icons.image_not_supported_outlined,
                            size: 18,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                label,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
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

class TrustBadge extends StatelessWidget {
  const TrustBadge({required this.icon, required this.text, super.key});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: AppColors.primary, size: 20),
          const SizedBox(width: 10),
          Text(
            text,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF2B4477),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class ActiveRepairCard extends StatelessWidget {
  const ActiveRepairCard({
    required this.deviceName,
    required this.status,
    required this.eta,
    this.onTap,
    super.key,
  });

  final String deviceName;
  final String status;
  final String eta;
  final VoidCallback? onTap;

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
                blurRadius: 12,
                offset: Offset(0, 6),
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
                      deviceName,
                      style: textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF1B3A72),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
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
                ],
              ),
              const SizedBox(height: 8),
              Text(
                eta,
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF5F6E8E),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'View details',
                style: textTheme.labelLarge?.copyWith(
                  color: AppColors.primary,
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
        color: const Color(0xFF132D63),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _HeroSlideData {
  const _HeroSlideData({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
}

class _BrandVisualData {
  const _BrandVisualData({required this.name, required this.imageUrl});

  final String name;
  final String imageUrl;
}

class _IssueVisualData {
  const _IssueVisualData({
    required this.label,
    required this.icon,
    required this.imageUrl,
  });

  final String label;
  final IconData icon;
  final String imageUrl;
}

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../theme/spacing.dart';
import 'app_shimmer.dart';
import 'fade_slide_in.dart';
import 'pressable_scale.dart';

class AppInteractiveCard extends StatelessWidget {
  const AppInteractiveCard({
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.border,
    this.color,
    this.delay = Duration.zero,
    this.animated = false,
    this.borderRadius,
    this.shadows,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Border? border;
  final Color? color;
  final Duration delay;
  final bool animated;
  final BorderRadius? borderRadius;
  final List<BoxShadow>? shadows;

  @override
  Widget build(BuildContext context) {
    final BorderRadius resolvedRadius =
        borderRadius ?? BorderRadius.circular(AppSpacing.radiusSm);

    Widget card = Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: resolvedRadius,
        child: Ink(
          padding: padding,
          decoration: BoxDecoration(
            color: color ?? Colors.white,
            borderRadius: resolvedRadius,
            border: border,
            boxShadow: shadows ?? AppShadows.cardSoft,
          ),
          child: child,
        ),
      ),
    );

    if (onTap != null) {
      card = PressableScale(hapticFeedback: true, child: card);
    }

    if (animated) {
      card = FadeSlideIn(delay: delay, child: card);
    }

    return card;
  }
}

class AppCardSkeleton extends StatelessWidget {
  const AppCardSkeleton({
    this.height = 120,
    this.radius = AppSpacing.radiusSm,
    super.key,
  });

  final double height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return AppShimmer(
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }
}

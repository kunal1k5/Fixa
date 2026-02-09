import 'package:flutter/material.dart';

class AppSpacing {
  const AppSpacing._();

  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  static const double pageHorizontal = md;
  static const double sectionGap = lg;

  static const double radiusXs = 12;
  static const double radiusSm = 16;
  static const double radius = 20;
  static const double radiusLg = 24;

  static const double buttonHeight = 56;
  static const double iconSize = 22;

  static const EdgeInsets pagePadding = EdgeInsets.symmetric(
    horizontal: pageHorizontal,
    vertical: md,
  );
}

import 'package:flutter/material.dart';

import 'motion.dart';
import 'spacing.dart';
import 'text_styles.dart';

class AppColors {
  const AppColors._();

  static const Color primary = Color(0xFF345DDE);
  static const Color secondary = Color(0xFF5A7AE8);
  static const Color accent = Color(0xFF19B8A6);

  static const Color backgroundLight = Color(0xFFFAFBFF);
  static const Color surfaceLight = Colors.white;
  static const Color surfaceLightAlt = Color(0xFFF2F6FF);

  static const Color backgroundDark = Color(0xFF0B1220);
  static const Color surfaceDark = Color(0xFF111A2D);

  static const Color textPrimary = Color(0xFF173A7C);
  static const Color textSecondary = Color(0xFF5E6C8B);
}

class AppShadows {
  const AppShadows._();

  static const List<BoxShadow> card = <BoxShadow>[
    BoxShadow(color: Color(0x14142B6F), blurRadius: 12, offset: Offset(0, 6)),
  ];

  static const List<BoxShadow> cardSoft = <BoxShadow>[
    BoxShadow(color: Color(0x10142B6F), blurRadius: 8, offset: Offset(0, 4)),
  ];
}

ThemeData _baseTheme(Brightness brightness) {
  final bool isDark = brightness == Brightness.dark;
  final ColorScheme colorScheme =
      ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: brightness,
      ).copyWith(
        primary: AppColors.primary,
        secondary: AppColors.secondary,
        tertiary: AppColors.accent,
        surface: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      );

  final ThemeData base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: colorScheme,
    splashFactory: InkRipple.splashFactory,
  );

  final TextTheme textTheme = AppTextStyles.build(base.textTheme).apply(
    bodyColor: isDark ? const Color(0xFFE9EEFF) : AppColors.textPrimary,
    displayColor: isDark ? const Color(0xFFE9EEFF) : const Color(0xFF132D63),
  );

  final RoundedRectangleBorder buttonShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(AppSpacing.radius),
  );

  return base.copyWith(
    scaffoldBackgroundColor: isDark
        ? AppColors.backgroundDark
        : AppColors.backgroundLight,
    textTheme: textTheme,
    iconTheme: const IconThemeData(size: AppSpacing.iconSize),
    appBarTheme: base.appBarTheme.copyWith(
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
      titleTextStyle: textTheme.titleLarge,
    ),
    cardTheme: CardThemeData(
      color: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      elevation: 0,
      shadowColor: const Color(0x14142B6F),
      margin: EdgeInsets.zero,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      elevation: 12,
      selectedItemColor: AppColors.primary,
      unselectedItemColor: const Color(0xFF7889AC),
      selectedLabelStyle: textTheme.labelMedium?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      unselectedLabelStyle: textTheme.labelMedium,
      type: BottomNavigationBarType.fixed,
      backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
      indicatorColor: AppColors.primary.withValues(alpha: 0.12),
      labelTextStyle: WidgetStatePropertyAll<TextStyle?>(textTheme.labelMedium),
      iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((
        Set<WidgetState> states,
      ) {
        final bool selected = states.contains(WidgetState.selected);
        return IconThemeData(
          color: selected ? AppColors.primary : const Color(0xFF7889AC),
          size: AppSpacing.iconSize,
        );
      }),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconSize: const WidgetStatePropertyAll<double>(AppSpacing.iconSize),
        foregroundColor: WidgetStatePropertyAll<Color>(
          isDark ? const Color(0xFFE9EEFF) : AppColors.textPrimary,
        ),
      ),
    ),
    listTileTheme: ListTileThemeData(
      iconColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll<Size>(
          Size(double.infinity, AppSpacing.buttonHeight),
        ),
        shape: WidgetStatePropertyAll<RoundedRectangleBorder>(buttonShape),
        textStyle: WidgetStatePropertyAll<TextStyle?>(textTheme.titleMedium),
        animationDuration: AppMotion.tap,
        elevation: WidgetStateProperty.resolveWith<double>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.disabled)) return 0;
          if (states.contains(WidgetState.pressed)) return 1;
          return 0;
        }),
        backgroundColor: WidgetStateProperty.resolveWith<Color?>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.disabled)) {
            return AppColors.primary.withValues(alpha: 0.38);
          }
          if (states.contains(WidgetState.pressed)) {
            return const Color(0xFF2F53C7);
          }
          return AppColors.primary;
        }),
        overlayColor: WidgetStateProperty.resolveWith<Color?>((
          Set<WidgetState> states,
        ) {
          if (states.contains(WidgetState.pressed)) {
            return Colors.white.withValues(alpha: 0.08);
          }
          return null;
        }),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll<Size>(
          Size(double.infinity, AppSpacing.buttonHeight),
        ),
        shape: WidgetStatePropertyAll<RoundedRectangleBorder>(buttonShape),
        textStyle: WidgetStatePropertyAll<TextStyle?>(textTheme.titleMedium),
        side: WidgetStateProperty.resolveWith<BorderSide>((
          Set<WidgetState> states,
        ) {
          final Color color = states.contains(WidgetState.pressed)
              ? AppColors.primary
              : colorScheme.outlineVariant;
          return BorderSide(color: color);
        }),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
        textStyle: WidgetStatePropertyAll<TextStyle?>(textTheme.labelLarge),
        foregroundColor: const WidgetStatePropertyAll<Color>(AppColors.primary),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: isDark ? const Color(0xFF0E1628) : Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md,
      ),
      labelStyle: textTheme.bodyMedium?.copyWith(
        color: AppColors.textSecondary,
      ),
      hintStyle: textTheme.bodyMedium?.copyWith(color: const Color(0xFF93A0BC)),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        borderSide: BorderSide(color: colorScheme.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.4),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: colorScheme.outlineVariant.withValues(alpha: 0.8),
      space: AppSpacing.lg,
      thickness: 1,
    ),
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: <TargetPlatform, PageTransitionsBuilder>{
        TargetPlatform.android: AppFadeSlidePageTransitionsBuilder(),
        TargetPlatform.iOS: AppFadeSlidePageTransitionsBuilder(),
        TargetPlatform.linux: AppFadeSlidePageTransitionsBuilder(),
        TargetPlatform.macOS: AppFadeSlidePageTransitionsBuilder(),
        TargetPlatform.windows: AppFadeSlidePageTransitionsBuilder(),
      },
    ),
  );
}

final ThemeData fixaLightTheme = _baseTheme(Brightness.light);
final ThemeData fixaDarkTheme = _baseTheme(Brightness.dark);

class AppFadeSlidePageTransitionsBuilder extends PageTransitionsBuilder {
  const AppFadeSlidePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final Animation<Offset> slideAnimation = Tween<Offset>(
      begin: const Offset(0.04, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));

    final Animation<double> fadeAnimation = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOut,
    );

    return FadeTransition(
      opacity: fadeAnimation,
      child: SlideTransition(position: slideAnimation, child: child),
    );
  }
}

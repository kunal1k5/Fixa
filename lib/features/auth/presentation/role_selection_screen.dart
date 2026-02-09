import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/user_role.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/fade_slide_in.dart';
import '../../../core/widgets/pressable_scale.dart';

class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  void _continueWithRole(BuildContext context, UserRole role) {
    switch (role) {
      case UserRole.customer:
        context.go('/app/customer');
      case UserRole.admin:
        context.go('/app/admin');
      case UserRole.technician:
        context.go('/app/technician');
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Select Role')),
      body: SafeArea(
        top: false,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: <Widget>[
            Text(
              'Choose role to continue',
              style: textTheme.headlineSmall?.copyWith(
                color: const Color(0xFF132D63),
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Dummy role selection for multi-role app flow. Backend auth mapping will be added later.',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            ...List<Widget>.generate(UserRole.values.length, (int index) {
              final UserRole role = UserRole.values[index];
              final Duration delay = Duration(milliseconds: 80 + (index * 70));
              return FadeSlideIn(
                delay: delay,
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: index == UserRole.values.length - 1 ? 0 : 12,
                  ),
                  child: _RoleOptionCard(
                    role: role,
                    onTap: () => _continueWithRole(context, role),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _RoleOptionCard extends StatelessWidget {
  const _RoleOptionCard({required this.role, required this.onTap});

  final UserRole role;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    final IconData icon = switch (role) {
      UserRole.customer => Icons.person_outline_rounded,
      UserRole.admin => Icons.admin_panel_settings_outlined,
      UserRole.technician => Icons.handyman_outlined,
    };

    final String subtitle = switch (role) {
      UserRole.customer => 'Book and track repair services',
      UserRole.admin => 'Manage operations and business workflows',
      UserRole.technician => 'Handle assigned jobs and updates',
    };

    return PressableScale(
      hapticFeedback: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
          onTap: onTap,
          child: Ink(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              border: Border.all(color: const Color(0xFFDDE6FA)),
              boxShadow: AppShadows.cardSoft,
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0x1A345DDE),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        role.label,
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: AppColors.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

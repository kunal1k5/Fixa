import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/user_role.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  UserRole _selectedRole = UserRole.customer;

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : const Color(0xFF0D1B3D);
    final subtitleColor = isDark ? Colors.white70 : const Color(0xFF4C5A77);

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? const [
                    Color(0xFF081127),
                    Color(0xFF111C38),
                    Color(0xFF1A2A54),
                  ]
                : const [
                    Color(0xFFF8FAFF),
                    Color(0xFFF0F4FF),
                    Color(0xFFE7EEFF),
                  ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool wide = constraints.maxWidth >= 880;

              final brandPanel = Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF2864FF), Color(0xFF5D7BFF)],
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x332864FF),
                      blurRadius: 28,
                      offset: Offset(0, 14),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.build_circle_rounded,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'FIXA',
                      style: textTheme.displaySmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Smart, AI-powered mobile repairs',
                      style: textTheme.titleMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.92),
                        fontWeight: FontWeight.w500,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              );

              final authPanel = Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF0F1B37) : Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: isDark
                          ? Colors.black.withValues(alpha: 0.25)
                          : const Color(0x1A102B7A),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Login or Sign up',
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: titleColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Complete dummy login, then choose role in the next step.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: subtitleColor,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    RoleSelector(
                      selectedRole: _selectedRole,
                      onChanged: (role) => setState(() => _selectedRole = role),
                    ),
                    const SizedBox(height: 24),
                    AuthButton(
                      label: 'Continue with Phone (OTP)',
                      icon: Icons.phone_iphone_rounded,
                      isPrimary: true,
                      onPressed: () => context.go('/role-select'),
                    ),
                    const SizedBox(height: 12),
                    AuthButton(
                      label: 'Continue with Email',
                      icon: Icons.mail_outline_rounded,
                      isPrimary: false,
                      onPressed: () => context.go('/role-select'),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'By continuing, you agree to Terms and Privacy Policy.',
                      style: textTheme.bodySmall?.copyWith(
                        color: subtitleColor,
                      ),
                    ),
                  ],
                ),
              );

              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1100),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 24,
                    ),
                    child: wide
                        ? Row(
                            children: [
                              Expanded(flex: 11, child: brandPanel),
                              const SizedBox(width: 24),
                              Expanded(flex: 10, child: authPanel),
                            ],
                          )
                        : Column(
                            children: [
                              SizedBox(
                                height: 250,
                                width: double.infinity,
                                child: brandPanel,
                              ),
                              const SizedBox(height: 16),
                              authPanel,
                            ],
                          ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class RoleSelector extends StatelessWidget {
  const RoleSelector({
    required this.selectedRole,
    required this.onChanged,
    super.key,
  });

  final UserRole selectedRole;
  final ValueChanged<UserRole> onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2748) : const Color(0xFFF2F5FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _RolePill(
            label: 'Customer',
            selected: selectedRole == UserRole.customer,
            onTap: () => onChanged(UserRole.customer),
            textTheme: textTheme,
          ),
          _RolePill(
            label: 'Admin',
            selected: selectedRole == UserRole.admin,
            onTap: () => onChanged(UserRole.admin),
            textTheme: textTheme,
          ),
          _RolePill(
            label: 'Technician',
            selected: selectedRole == UserRole.technician,
            onTap: () => onChanged(UserRole.technician),
            textTheme: textTheme,
          ),
        ],
      ),
    );
  }
}

class _RolePill extends StatelessWidget {
  const _RolePill({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.textTheme,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF315DFF) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          boxShadow: selected
              ? const [
                  BoxShadow(
                    color: Color(0x33315DFF),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
              child: Text(
                label,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : const Color(0xFF5E6B87),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AuthButton extends StatelessWidget {
  const AuthButton({
    required this.label,
    required this.icon,
    required this.isPrimary,
    required this.onPressed,
    super.key,
  });

  final String label;
  final IconData icon;
  final bool isPrimary;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(22),
        child: Ink(
          height: 58,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: isPrimary
                ? const LinearGradient(
                    colors: [Color(0xFF2D63FF), Color(0xFF5378FF)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  )
                : null,
            color: isPrimary ? null : const Color(0xFFF8FAFF),
            border: isPrimary
                ? null
                : Border.all(color: const Color(0xFFD7E2FF)),
            boxShadow: isPrimary
                ? const [
                    BoxShadow(
                      color: Color(0x332D63FF),
                      blurRadius: 16,
                      offset: Offset(0, 8),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: isPrimary ? Colors.white : const Color(0xFF315DFF),
              ),
              const SizedBox(width: 10),
              Text(
                label,
                style: textTheme.titleSmall?.copyWith(
                  color: isPrimary ? Colors.white : const Color(0xFF1A3368),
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

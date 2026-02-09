import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

import 'legal_screen.dart';
import 'support_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _notificationsEnabled = true;

  Future<void> _showLogoutDialog() async {
    await showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        final TextTheme textTheme = Theme.of(context).textTheme;

        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSpacing.radius)),
          title: Text(
            'Logout from FIXA?',
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          content: Text(
            'You can log back in anytime. This is a UI confirmation placeholder.',
            style: textTheme.bodyMedium?.copyWith(color: const Color(0xFF5F6E8E)),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
                child: Text(
                  'Profile',
                  style: textTheme.headlineSmall?.copyWith(
                    color: const Color(0xFF132D63),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: ProfileHeader(
                  name: 'Kunal Sharma',
                  contact: '+91 98XXXXXX21  •  kunal@example.com',
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 16)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SettingsSection(
                  title: 'Account',
                  children: <Widget>[
                    SettingsTile(
                      icon: Icons.location_on_outlined,
                      label: 'Saved addresses',
                      showChevron: true,
                      onTap: () {
                        // Placeholder account action.
                      },
                    ),
                    SettingsTile(
                      icon: Icons.notifications_none_rounded,
                      label: 'Notification preferences',
                      trailing: Switch.adaptive(
                        value: _notificationsEnabled,
                        onChanged: (bool value) => setState(() => _notificationsEnabled = value),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 14)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: SettingsSection(
                  title: 'Support & Legal',
                  children: <Widget>[
                    SettingsTile(
                      icon: Icons.support_agent_rounded,
                      label: 'Help & Support',
                      showChevron: true,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const SupportScreen(),
                          ),
                        );
                      },
                    ),
                    SettingsTile(
                      icon: Icons.shield_outlined,
                      label: 'Terms & Privacy',
                      showChevron: true,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => const LegalScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
                child: LogoutButton(onTap: _showLogoutDialog),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.name,
    required this.contact,
    super.key,
  });

  final String name;
  final String contact;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppSpacing.radius),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x14102B7A), blurRadius: 14, offset: Offset(0, 7)),
        ],
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 62,
            height: 62,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: <Color>[AppColors.primary, AppColors.secondary],
              ),
            ),
            child: const Icon(Icons.person_rounded, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  name,
                  style: textTheme.titleLarge?.copyWith(
                    color: const Color(0xFF173A7C),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  contact,
                  style: textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF6F7FA2),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            onPressed: () {
              // Placeholder edit profile action.
            },
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
    );
  }
}

class SettingsSection extends StatelessWidget {
  const SettingsSection({
    required this.title,
    required this.children,
    super.key,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 10),
          child: Text(
            title,
            style: textTheme.titleMedium?.copyWith(
              color: const Color(0xFF233C70),
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x12102B7A), blurRadius: 12, offset: Offset(0, 6)),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class SettingsTile extends StatelessWidget {
  const SettingsTile({
    required this.icon,
    required this.label,
    this.showChevron = false,
    this.trailing,
    this.onTap,
    super.key,
  });

  final IconData icon;
  final String label;
  final bool showChevron;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: <Widget>[
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0x1A345DDE),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, size: 20, color: const Color(0xFF345DDE)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFF203B6E),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              trailing ??
                  (showChevron
                      ? const Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA9C8))
                      : const SizedBox.shrink()),
            ],
          ),
        ),
      ),
    );
  }
}

class LogoutButton extends StatelessWidget {
  const LogoutButton({required this.onTap, super.key});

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
          height: 54,
          decoration: BoxDecoration(
            color: const Color(0xFFEFF4FF),
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            border: Border.all(color: const Color(0xFFD6E1FA)),
          ),
          child: Center(
            child: Text(
              'Logout',
              style: textTheme.titleMedium?.copyWith(
                color: const Color(0xFF355DDE),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


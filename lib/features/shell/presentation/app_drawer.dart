import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

enum AppDrawerDestination {
  services,
  stores,
  offers,
  raiseComplaints,
  faq,
  refurbishedPhones,
  contactUs,
  termsAndPrivacy,
  logout,
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({required this.onDestinationSelected, super.key});

  final ValueChanged<AppDrawerDestination> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Drawer(
      backgroundColor: AppColors.backgroundLight,
      child: SafeArea(
        child: Column(
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(
                    color: const Color(0xFFDDE6FA).withValues(alpha: 0.9),
                  ),
                ),
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: <Color>[AppColors.primary, AppColors.secondary],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.build_circle_rounded,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          'FIXA',
                          style: textTheme.titleLarge?.copyWith(
                            color: const Color(0xFF173A7C),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          'Kunal Sharma  |  +91 98XXXXXX21',
                          style: textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF6A7A9C),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
                children: <Widget>[
                  _DrawerMenuTile(
                    icon: Icons.miscellaneous_services_outlined,
                    label: 'Services',
                    onTap: () =>
                        onDestinationSelected(AppDrawerDestination.services),
                  ),
                  _DrawerMenuTile(
                    icon: Icons.storefront_outlined,
                    label: 'Stores',
                    onTap: () =>
                        onDestinationSelected(AppDrawerDestination.stores),
                  ),
                  _DrawerMenuTile(
                    icon: Icons.local_offer_outlined,
                    label: 'Offers',
                    onTap: () =>
                        onDestinationSelected(AppDrawerDestination.offers),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(8, 8, 8, 6),
                    child: Divider(height: 1),
                  ),
                  _DrawerMenuTile(
                    icon: Icons.report_gmailerrorred_outlined,
                    label: 'Raise Complaints',
                    onTap: () => onDestinationSelected(
                      AppDrawerDestination.raiseComplaints,
                    ),
                  ),
                  _DrawerMenuTile(
                    icon: Icons.quiz_outlined,
                    label: 'FAQ',
                    onTap: () =>
                        onDestinationSelected(AppDrawerDestination.faq),
                  ),
                  _DrawerMenuTile(
                    icon: Icons.phonelink_setup_outlined,
                    label: 'Refurbished Phones',
                    onTap: () => onDestinationSelected(
                      AppDrawerDestination.refurbishedPhones,
                    ),
                  ),
                  _DrawerMenuTile(
                    icon: Icons.support_agent_outlined,
                    label: 'Contact Us',
                    onTap: () =>
                        onDestinationSelected(AppDrawerDestination.contactUs),
                  ),
                  _DrawerMenuTile(
                    icon: Icons.gavel_rounded,
                    label: 'Terms & Privacy',
                    onTap: () => onDestinationSelected(
                      AppDrawerDestination.termsAndPrivacy,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  _DrawerMenuTile(
                    icon: Icons.logout_rounded,
                    label: 'Logout',
                    danger: true,
                    onTap: () =>
                        onDestinationSelected(AppDrawerDestination.logout),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerMenuTile extends StatelessWidget {
  const _DrawerMenuTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final Color foreground = danger
        ? const Color(0xFFB13A4D)
        : const Color(0xFF1F3A72);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          child: Row(
            children: <Widget>[
              Icon(icon, size: 22, color: foreground),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: textTheme.bodyLarge?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: foreground.withValues(alpha: 0.55),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

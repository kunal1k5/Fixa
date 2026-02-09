import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Help & Support',
          style: textTheme.titleLarge?.copyWith(
            color: const Color(0xFF132D63),
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: <Widget>[
            Text(
              'How can we help you today?',
              style: textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF5E6C8B),
              ),
            ),
            const SizedBox(height: 14),
            const _SupportTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'Chat with FIXA Support',
              subtitle: 'Fast help for repair updates and questions',
            ),
            const SizedBox(height: 10),
            const _SupportTile(
              icon: Icons.report_problem_outlined,
              title: 'Raise a complaint',
              subtitle: 'Share an issue and our team will review it',
            ),
            const SizedBox(height: 10),
            const _SupportTile(
              icon: Icons.quiz_outlined,
              title: 'FAQs',
              subtitle: 'Quick answers to common questions',
            ),
            const SizedBox(height: 10),
            const _SupportTile(
              icon: Icons.alternate_email_rounded,
              title: 'Contact FIXA',
              subtitle: 'support@fixa.app  •  +91 1800-000-000',
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: const Color(0xFFDDE6FA)),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.info_outline_rounded, color: Color(0xFF7D8FB3)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'No open support tickets right now.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF6A7A9B),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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

class _SupportTile extends StatelessWidget {
  const _SupportTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        onTap: () {
          // Placeholder support action.
        },
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x12102B7A), blurRadius: 10, offset: Offset(0, 5)),
            ],
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0x1A345DDE),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(icon, color: AppColors.primary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      style: textTheme.bodyLarge?.copyWith(
                        color: const Color(0xFF203B6E),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF6D7EA3),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: Color(0xFF9AA9C8)),
            ],
          ),
        ),
      ),
    );
  }
}



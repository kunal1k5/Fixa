import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

class ContactUsScreen extends StatelessWidget {
  const ContactUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Contact Us')),
      body: SafeArea(
        top: false,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: <Widget>[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: const Color(0xFFDDE6FA)),
                boxShadow: const <BoxShadow>[
                  BoxShadow(color: Color(0x12102B7A), blurRadius: 10, offset: Offset(0, 5)),
                ],
              ),
              child: Column(
                children: <Widget>[
                  _ContactTile(
                    icon: Icons.phone_in_talk_rounded,
                    title: 'Phone',
                    value: '+91 1800-000-000',
                  ),
                  const SizedBox(height: 12),
                  _ContactTile(
                    icon: Icons.email_outlined,
                    title: 'Email',
                    value: 'support@fixa.app',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: AppSpacing.buttonHeight,
              child: FilledButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('WhatsApp action (UI only).')),
                  );
                },
                icon: const Icon(Icons.chat_rounded),
                label: const Text('Chat on WhatsApp'),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Support hours: Mon-Sat, 9:00 AM - 8:00 PM',
              style: textTheme.bodySmall?.copyWith(color: const Color(0xFF6A7A9C)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  const _ContactTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Row(
      children: <Widget>[
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0x1A345DDE),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: textTheme.bodySmall?.copyWith(color: const Color(0xFF7384A7)),
            ),
            Text(
              value,
              style: textTheme.bodyLarge?.copyWith(
                color: const Color(0xFF1E376A),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  static const List<_PrivacySection> _sections = <_PrivacySection>[
    _PrivacySection(
      title: '1. Information We Collect',
      body:
          'FIXA collects your basic contact details, device information, and service request information required to process repairs and communicate updates.',
    ),
    _PrivacySection(
      title: '2. How We Use Your Data',
      body:
          'Your data is used for order processing, service communication, quality assurance, and improving customer support workflows.',
    ),
    _PrivacySection(
      title: '3. Data Sharing',
      body:
          'FIXA does not sell customer data. Data may be shared with authorized service partners only for repair fulfillment and support.',
    ),
    _PrivacySection(
      title: '4. Data Security',
      body:
          'We use operational safeguards to protect personal data from unauthorized access, misuse, or disclosure during service lifecycle.',
    ),
    _PrivacySection(
      title: '5. Contact for Privacy Queries',
      body:
          'For any privacy concerns, contact support@fixa.app. We review all requests and respond within a reasonable timeline.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          itemCount: _sections.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (BuildContext context, int index) {
            final _PrivacySection section = _sections[index];
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFDDE6FA)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    section.title,
                    style: textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF1C3A72),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    section.body,
                    style: textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5E6C8B),
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _PrivacySection {
  const _PrivacySection({
    required this.title,
    required this.body,
  });

  final String title;
  final String body;
}

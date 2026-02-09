import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  static const List<_SectionData> _sections = <_SectionData>[
    _SectionData(
      title: '1. Service Scope',
      body:
          'FIXA provides diagnostics, repair and support services for supported mobile devices. Repair timelines depend on issue complexity and parts availability.',
    ),
    _SectionData(
      title: '2. Pricing and Estimates',
      body:
          'All displayed prices are estimates. Final charges are confirmed after physical inspection and customer approval before completing the repair.',
    ),
    _SectionData(
      title: '3. Device Handover',
      body:
          'Customers must provide valid order details at handover. Devices should be backed up before repair, as data safety cannot be guaranteed in all hardware cases.',
    ),
    _SectionData(
      title: '4. Warranty',
      body:
          'Warranty applicability varies by repair type and replaced component. Physical or liquid damage after service is not covered under standard warranty.',
    ),
    _SectionData(
      title: '5. Cancellations',
      body:
          'Order cancellation is allowed before active repair begins. Once parts are allocated or work starts, cancellation charges may apply.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Terms & Conditions')),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          itemCount: _sections.length,
          separatorBuilder: (_, __) => const SizedBox(height: 14),
          itemBuilder: (BuildContext context, int index) {
            final _SectionData section = _sections[index];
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

class _SectionData {
  const _SectionData({
    required this.title,
    required this.body,
  });

  final String title;
  final String body;
}

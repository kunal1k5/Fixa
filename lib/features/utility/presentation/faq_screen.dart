import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  static const List<_FaqItem> _faqs = <_FaqItem>[
    _FaqItem(
      question: 'How long does a typical repair take?',
      answer:
          'Most common repairs are completed within the same day. Complex issues may require additional inspection time.',
    ),
    _FaqItem(
      question: 'Do you provide warranty on repairs?',
      answer:
          'Yes. FIXA provides limited warranty coverage depending on the repair type and parts used.',
    ),
    _FaqItem(
      question: 'How is final pricing decided?',
      answer:
          'You receive an estimate first. Final pricing is confirmed after technician inspection and your approval.',
    ),
    _FaqItem(
      question: 'Can I track my repair status?',
      answer:
          'Yes. You can track progress from the My Orders section and contact support anytime.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('FAQ')),
      body: SafeArea(
        top: false,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: <Widget>[
            Text(
              'Frequently Asked Questions',
              style: textTheme.titleLarge?.copyWith(
                color: const Color(0xFF173A7C),
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            ..._faqs.map((item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    border: Border.all(color: const Color(0xFFDDE6FA)),
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                      childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                      collapsedIconColor: AppColors.primary,
                      iconColor: AppColors.primary,
                      title: Text(
                        item.question,
                        style: textTheme.bodyLarge?.copyWith(
                          color: const Color(0xFF203B6E),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      children: <Widget>[
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            item.answer,
                            style: textTheme.bodyMedium?.copyWith(
                              color: const Color(0xFF5E6C8B),
                              height: 1.45,
                            ),
                          ),
                        ),
                      ],
                    ),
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

class _FaqItem {
  const _FaqItem({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

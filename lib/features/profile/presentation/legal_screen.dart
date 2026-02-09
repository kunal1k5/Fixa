import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

enum LegalDocType { terms, privacy, refund }

class LegalScreen extends StatefulWidget {
  const LegalScreen({
    this.initialDoc = LegalDocType.terms,
    super.key,
  });

  final LegalDocType initialDoc;

  @override
  State<LegalScreen> createState() => _LegalScreenState();
}

class _LegalScreenState extends State<LegalScreen> {
  late LegalDocType _selected;

  static const Map<LegalDocType, String> _titles = <LegalDocType, String>{
    LegalDocType.terms: 'Terms & Conditions',
    LegalDocType.privacy: 'Privacy Policy',
    LegalDocType.refund: 'Refund & Cancellation Policy',
  };

  static const Map<LegalDocType, String> _content = <LegalDocType, String>{
    LegalDocType.terms:
        'These terms govern your use of FIXA services. By requesting a repair, you agree to service scope, estimated timelines, and final verification after inspection. All repair outcomes depend on device condition and component availability.',
    LegalDocType.privacy:
        'FIXA collects only the minimum information required to process service requests, updates, and support. Customer data is handled with secure practices and used for service operations only.',
    LegalDocType.refund:
        'Refunds and cancellations are evaluated based on repair stage. If cancellation is requested before work begins, charges may be waived. After work starts, costs may apply for diagnostics or parts already used.',
  };

  @override
  void initState() {
    super.initState();
    _selected = widget.initialDoc;
  }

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
          'Legal',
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
            _LegalTile(
              title: _titles[LegalDocType.terms]!,
              selected: _selected == LegalDocType.terms,
              onTap: () => setState(() => _selected = LegalDocType.terms),
            ),
            const SizedBox(height: 10),
            _LegalTile(
              title: _titles[LegalDocType.privacy]!,
              selected: _selected == LegalDocType.privacy,
              onTap: () => setState(() => _selected = LegalDocType.privacy),
            ),
            const SizedBox(height: 10),
            _LegalTile(
              title: _titles[LegalDocType.refund]!,
              selected: _selected == LegalDocType.refund,
              onTap: () => setState(() => _selected = LegalDocType.refund),
            ),
            const SizedBox(height: 16),
            Container(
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
                    _titles[_selected]!,
                    style: textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF1C3A72),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 220,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Text(
                        _content[_selected]!,
                        style: textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF5E6C8B),
                          height: 1.45,
                        ),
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

class _LegalTile extends StatelessWidget {
  const _LegalTile({
    required this.title,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final bool selected;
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
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: selected ? const Color(0x1A345DDE) : Colors.white,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
            border: Border.all(
              color: selected ? AppColors.primary : const Color(0xFFDDE6FA),
              width: selected ? 1.4 : 1,
            ),
          ),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  title,
                  style: textTheme.bodyLarge?.copyWith(
                    color: const Color(0xFF203B6E),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Icon(
                selected ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
                color: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

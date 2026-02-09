import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class BookRepairStep4ReviewScreen extends StatelessWidget {
  const BookRepairStep4ReviewScreen({
    required this.deviceName,
    required this.selectedIssues,
    required this.mediaCount,
    super.key,
  });

  final String deviceName;
  final List<String> selectedIssues;
  final int mediaCount;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFF),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const _StepHeader(step: 4, totalSteps: 4),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                children: <Widget>[
                  Text(
                    'Review & Proceed',
                    style: textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF132D63),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Please confirm your details before requesting estimate.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5E6C8B),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _SummaryCard(
                    deviceName: deviceName,
                    selectedIssues: selectedIssues,
                    mediaCount: mediaCount,
                  ),
                  const SizedBox(height: 14),
                  const _TrustNoteCard(
                    icon: Icons.health_and_safety_rounded,
                    text: 'Free diagnosis',
                  ),
                  const SizedBox(height: 10),
                  const _TrustNoteCard(
                    icon: Icons.receipt_long_rounded,
                    text: 'Transparent pricing',
                  ),
                ],
              ),
            ),
            _PrimaryCtaBar(
              label: 'Get Repair Estimate',
              enabled: true,
              onPressed: () {
                HapticFeedback.selectionClick();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Estimate flow captured (UI demo).')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.step, required this.totalSteps});

  final int step;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Step $step of $totalSteps',
            style: textTheme.labelLarge?.copyWith(
              color: const Color(0xFF345DDE),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: step / totalSteps,
              minHeight: 8,
              backgroundColor: const Color(0xFFDCE5FB),
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF345DDE)),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.deviceName,
    required this.selectedIssues,
    required this.mediaCount,
  });

  final String deviceName;
  final List<String> selectedIssues;
  final int mediaCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x12102B7A), blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _SummaryRow(label: 'Device', value: deviceName),
          const SizedBox(height: 10),
          _SummaryRow(
            label: 'Issues',
            value: selectedIssues.join(', '),
          ),
          const SizedBox(height: 10),
          _SummaryRow(
            label: 'Media count',
            value: '$mediaCount item${mediaCount == 1 ? '' : 's'}',
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          width: 92,
          child: Text(
            label,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF7B8CAD),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF203B6E),
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _TrustNoteCard extends StatelessWidget {
  const _TrustNoteCard({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, color: const Color(0xFF345DDE), size: 20),
          const SizedBox(width: 10),
          Text(
            text,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF2B4477),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryCtaBar extends StatelessWidget {
  const _PrimaryCtaBar({
    required this.label,
    required this.enabled,
    required this.onPressed,
  });

  final String label;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: enabled ? 1 : 0.55,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: enabled ? onPressed : null,
            borderRadius: BorderRadius.circular(20),
            child: Ink(
              height: 56,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: <Color>[Color(0xFF2F63E6), Color(0xFF547BEE)],
                ),
                boxShadow: const <BoxShadow>[
                  BoxShadow(color: Color(0x332F63E6), blurRadius: 14, offset: Offset(0, 7)),
                ],
              ),
              child: Center(
                child: Text(
                  label,
                  style: textTheme.titleMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

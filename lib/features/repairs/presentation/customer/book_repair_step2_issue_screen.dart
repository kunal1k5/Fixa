import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'book_repair_step3_media_screen.dart';

class BookRepairStep2IssueScreen extends StatefulWidget {
  const BookRepairStep2IssueScreen({
    required this.deviceName,
    super.key,
  });

  final String deviceName;

  @override
  State<BookRepairStep2IssueScreen> createState() => _BookRepairStep2IssueScreenState();
}

class _BookRepairStep2IssueScreenState extends State<BookRepairStep2IssueScreen> {
  static const List<_IssueData> _issues = <_IssueData>[
    _IssueData('Screen damage', Icons.phone_android_rounded),
    _IssueData('Battery issue', Icons.battery_alert_rounded),
    _IssueData('Charging issue', Icons.bolt_rounded),
    _IssueData('Speaker issue', Icons.volume_up_rounded),
    _IssueData('Water damage', Icons.water_drop_rounded),
  ];

  final Set<String> _selectedIssues = <String>{};

  void _onContinue() {
    if (_selectedIssues.isEmpty) return;
    HapticFeedback.selectionClick();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookRepairStep3MediaScreen(
          deviceName: widget.deviceName,
          selectedIssues: _selectedIssues.toList(growable: false),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Scaffold(
      backgroundColor: const Color(0xFFFAFBFF),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const _StepHeader(step: 2, totalSteps: 4),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                children: <Widget>[
                  Text(
                    'What\'s the issue?',
                    style: textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF132D63),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select one or more issues for better diagnosis.',
                    style: textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5E6C8B),
                    ),
                  ),
                  const SizedBox(height: 18),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _issues.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.35,
                    ),
                    itemBuilder: (_, index) {
                      final _IssueData item = _issues[index];
                      final bool selected = _selectedIssues.contains(item.label);

                      return _IssueCard(
                        issue: item,
                        selected: selected,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            if (selected) {
                              _selectedIssues.remove(item.label);
                            } else {
                              _selectedIssues.add(item.label);
                            }
                          });
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            _PrimaryCtaBar(
              label: 'Continue',
              enabled: _selectedIssues.isNotEmpty,
              onPressed: _onContinue,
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

class _IssueCard extends StatelessWidget {
  const _IssueCard({
    required this.issue,
    required this.selected,
    required this.onTap,
  });

  final _IssueData issue;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected ? const Color(0x1A345DDE) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected ? const Color(0xFF345DDE) : const Color(0xFFDDE6FA),
              width: selected ? 1.4 : 1,
            ),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: Color(0x12102B7A), blurRadius: 10, offset: Offset(0, 5)),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFF345DDE) : const Color(0x1A345DDE),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  issue.icon,
                  color: selected ? Colors.white : const Color(0xFF345DDE),
                  size: 20,
                ),
              ),
              const Spacer(),
              Text(
                issue.label,
                style: textTheme.labelLarge?.copyWith(
                  color: const Color(0xFF223F75),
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

class _IssueData {
  const _IssueData(this.label, this.icon);

  final String label;
  final IconData icon;
}

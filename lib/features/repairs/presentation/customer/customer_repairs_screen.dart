import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomerRepairsScreen extends StatefulWidget {
  const CustomerRepairsScreen({super.key});

  @override
  State<CustomerRepairsScreen> createState() => _CustomerRepairsScreenState();
}

class _CustomerRepairsScreenState extends State<CustomerRepairsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  final List<TimelineStepData> _timeline = const <TimelineStepData>[
    TimelineStepData(title: 'Request received', timeLabel: 'Today, 10:10 AM'),
    TimelineStepData(title: 'Device picked up', timeLabel: 'Today, 11:40 AM'),
    TimelineStepData(title: 'Diagnosis completed', timeLabel: 'Today, 1:25 PM'),
    TimelineStepData(title: 'Repair in progress', timeLabel: 'Current stage'),
    TimelineStepData(title: 'Ready for delivery', timeLabel: 'Pending'),
  ];

  final int _currentStepIndex = 3;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 420),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.03),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic));
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[Color(0xFFF9FBFF), Color(0xFFF3F7FF), Color(0xFFECF2FF)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 18, 20, 110),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Repair Tracking',
                      style: textTheme.headlineSmall?.copyWith(
                        color: const Color(0xFF132D63),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Live status updates for your current repair.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF5E6C8B),
                      ),
                    ),
                    const SizedBox(height: 18),
                    const DeviceSummaryCard(
                      deviceName: 'iPhone 12',
                      issueSummary: 'Screen damage + touch lag',
                      repairId: 'FIXA-RP-2026-0142',
                      statusLabel: 'Repairing',
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(textTheme, 'Progress timeline'),
                    const SizedBox(height: 10),
                    StatusTimeline(
                      steps: _timeline,
                      currentStepIndex: _currentStepIndex,
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(textTheme, 'ETA & cost'),
                    const SizedBox(height: 10),
                    const EtaCostCard(
                      etaText: 'Estimated completion: Today, 7:30 PM',
                      estimatedCost: '?1,650',
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(textTheme, 'Technician'),
                    const SizedBox(height: 10),
                    const _TechnicianCard(),
                    const SizedBox(height: 14),
                    Center(
                      child: TextButton(
                        onPressed: () {
                          // Placeholder secondary action only.
                        },
                        child: Text(
                          'Need details? View inspection notes',
                          style: textTheme.labelLarge?.copyWith(
                            color: const Color(0xFF345DDE),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: const ActionButton(label: 'Chat with support'),
    );
  }

  Widget _sectionTitle(TextTheme textTheme, String title) {
    return Text(
      title,
      style: textTheme.titleLarge?.copyWith(
        color: const Color(0xFF132D63),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class DeviceSummaryCard extends StatelessWidget {
  const DeviceSummaryCard({
    required this.deviceName,
    required this.issueSummary,
    required this.repairId,
    required this.statusLabel,
    super.key,
  });

  final String deviceName;
  final String issueSummary;
  final String repairId;
  final String statusLabel;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x14102B7A), blurRadius: 16, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  deviceName,
                  style: textTheme.titleLarge?.copyWith(
                    color: const Color(0xFF143066),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0x1A345DDE),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  statusLabel,
                  style: textTheme.labelMedium?.copyWith(
                    color: const Color(0xFF345DDE),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            issueSummary,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF5F6E8E),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Repair ID: $repairId',
            style: textTheme.bodySmall?.copyWith(
              color: const Color(0xFF8190AF),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class StatusTimeline extends StatelessWidget {
  const StatusTimeline({
    required this.steps,
    required this.currentStepIndex,
    super.key,
  });

  final List<TimelineStepData> steps;
  final int currentStepIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x12102B7A), blurRadius: 14, offset: Offset(0, 7)),
        ],
      ),
      child: Column(
        children: List<Widget>.generate(steps.length, (int index) {
          final TimelineState state;
          if (index < currentStepIndex) {
            state = TimelineState.completed;
          } else if (index == currentStepIndex) {
            state = TimelineState.current;
          } else {
            state = TimelineState.upcoming;
          }

          return _TimelineRow(
            step: steps[index],
            state: state,
            isLast: index == steps.length - 1,
          );
        }),
      ),
    );
  }
}

class EtaCostCard extends StatelessWidget {
  const EtaCostCard({
    required this.etaText,
    required this.estimatedCost,
    super.key,
  });

  final String etaText;
  final String estimatedCost;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFDDE5FA)),
        boxShadow: const <BoxShadow>[
          BoxShadow(color: Color(0x12102B7A), blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              const Icon(Icons.schedule_rounded, color: Color(0xFF345DDE), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  etaText,
                  style: textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF2B4477),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 22, color: Color(0xFFE6ECFB)),
          Row(
            children: <Widget>[
              const Icon(Icons.payments_outlined, color: Color(0xFF345DDE), size: 20),
              const SizedBox(width: 8),
              Text(
                'Estimated cost',
                style: textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF5F6E8E),
                ),
              ),
              const Spacer(),
              Text(
                estimatedCost,
                style: textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF345DDE),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ActionButton extends StatelessWidget {
  const ActionButton({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(20, 10, 20, 14),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Placeholder primary action only.
          },
          child: Ink(
            height: 58,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: <Color>[Color(0xFF2F63E6), Color(0xFF547BEE)],
              ),
              boxShadow: const <BoxShadow>[
                BoxShadow(color: Color(0x332F63E6), blurRadius: 16, offset: Offset(0, 8)),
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
    );
  }
}

class _TechnicianCard extends StatelessWidget {
  const _TechnicianCard();

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE5FA)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: const Color(0x1A345DDE),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.engineering_rounded, color: Color(0xFF345DDE)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Aman Verma',
                  style: textTheme.titleSmall?.copyWith(
                    color: const Color(0xFF1E3A70),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: <Widget>[
                    const Icon(Icons.star_rounded, color: Color(0xFF345DDE), size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '4.8 rating',
                      style: textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF5F6E8E),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            onPressed: () {
              // Placeholder contact action only.
            },
            icon: const Icon(Icons.call_rounded),
          ),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.step,
    required this.state,
    required this.isLast,
  });

  final TimelineStepData step;
  final TimelineState state;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    final Color dotColor = switch (state) {
      TimelineState.completed => const Color(0xFF4C79F1),
      TimelineState.current => const Color(0xFF345DDE),
      TimelineState.upcoming => const Color(0xFFC8D4F4),
    };

    final Color lineColor = switch (state) {
      TimelineState.completed => const Color(0xFF85A4F9),
      TimelineState.current => const Color(0xFFAEC2FA),
      TimelineState.upcoming => const Color(0xFFE2E9FB),
    };

    final Color titleColor = switch (state) {
      TimelineState.completed => const Color(0xFF284A8B),
      TimelineState.current => const Color(0xFF173A7C),
      TimelineState.upcoming => const Color(0xFF8A98B6),
    };

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        SizedBox(
          width: 24,
          child: Column(
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                width: state == TimelineState.current ? 14 : 12,
                height: state == TimelineState.current ? 14 : 12,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                  boxShadow: state == TimelineState.current
                      ? const <BoxShadow>[
                          BoxShadow(
                            color: Color(0x33345DDE),
                            blurRadius: 10,
                            offset: Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
              ),
              if (!isLast)
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  width: 2,
                  height: 34,
                  color: lineColor,
                ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  step.title,
                  style: textTheme.titleSmall?.copyWith(
                    color: titleColor,
                    fontWeight: state == TimelineState.current ? FontWeight.w800 : FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  step.timeLabel,
                  style: textTheme.bodySmall?.copyWith(
                    color: const Color(0xFF7E8EAF),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

enum TimelineState { completed, current, upcoming }

class TimelineStepData {
  const TimelineStepData({
    required this.title,
    required this.timeLabel,
  });

  final String title;
  final String timeLabel;
}

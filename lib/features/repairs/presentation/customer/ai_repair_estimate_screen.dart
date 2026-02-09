import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AiRepairEstimateScreen extends StatefulWidget {
  const AiRepairEstimateScreen({super.key});

  @override
  State<AiRepairEstimateScreen> createState() => _AiRepairEstimateScreenState();
}

class _AiRepairEstimateScreenState extends State<AiRepairEstimateScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  bool _isSubmitting = false;

  final List<DetectedIssueData> _dummyIssues = const <DetectedIssueData>[
    DetectedIssueData(
      icon: Icons.phone_android_rounded,
      name: 'Screen damage',
      confidence: 'High confidence',
    ),
    DetectedIssueData(
      icon: Icons.touch_app_rounded,
      name: 'Touch response lag',
      confidence: 'Medium confidence',
    ),
    DetectedIssueData(
      icon: Icons.battery_6_bar_rounded,
      name: 'Battery health drop',
      confidence: 'High confidence',
    ),
  ];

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
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _onConfirmTap() async {
    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    // Placeholder loading to mimic request submission UX.
    await Future<void>.delayed(const Duration(milliseconds: 1100));

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Repair request confirmed (demo UI).')),
    );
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
              child: Column(
                children: <Widget>[
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          const AiHeader(),
                          const SizedBox(height: 22),
                          _SectionTitle(title: 'Detected issues'),
                          const SizedBox(height: 10),
                          ..._dummyIssues.map(
                            (issue) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: DetectedIssueCard(issue: issue),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const PriceEstimateCard(
                            minPrice: '?1,500',
                            maxPrice: '?1,800',
                          ),
                          const SizedBox(height: 18),
                          _SectionTitle(title: 'Trust & transparency'),
                          const SizedBox(height: 10),
                          const _TrustPoints(),
                          const SizedBox(height: 10),
                          Center(
                            child: TextButton(
                              onPressed: () {
                                // Placeholder: edit flow wiring can be added later.
                              },
                              child: Text(
                                'Edit issue details',
                                style: textTheme.labelLarge?.copyWith(
                                  color: const Color(0xFF345DDE),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 90),
                        ],
                      ),
                    ),
                  ),
                  PrimaryButton(
                    label: 'Confirm Repair Request',
                    isLoading: _isSubmitting,
                    onPressed: _onConfirmTap,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AiHeader extends StatelessWidget {
  const AiHeader({super.key});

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
          BoxShadow(
            color: Color(0x14102B7A),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0x1A345DDE),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(Icons.auto_awesome_rounded, size: 16, color: Color(0xFF345DDE)),
                const SizedBox(width: 6),
                Text(
                  'AI Insight',
                  style: textTheme.labelMedium?.copyWith(
                    color: const Color(0xFF345DDE),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'AI Repair Estimate',
            style: textTheme.headlineSmall?.copyWith(
              color: const Color(0xFF122A59),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Based on your device photos and model',
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF5E6C8B),
              height: 1.35,
            ),
          ),
        ],
      ),
    );
  }
}

class DetectedIssueCard extends StatelessWidget {
  const DetectedIssueCard({required this.issue, super.key});

  final DetectedIssueData issue;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFDDE5FA)),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x12102B7A),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0x1A315DFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(issue.icon, color: const Color(0xFF315DFF), size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  issue.name,
                  style: textTheme.titleSmall?.copyWith(
                    color: const Color(0xFF143066),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  issue.confidence,
                  style: textTheme.labelMedium?.copyWith(
                    color: const Color(0xFF4D6FBC),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PriceEstimateCard extends StatelessWidget {
  const PriceEstimateCard({
    required this.minPrice,
    required this.maxPrice,
    super.key,
  });

  final String minPrice;
  final String maxPrice;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[Color(0xFFEEF4FF), Color(0xFFE3ECFF)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFCFDBFF)),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x1A315DFF),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Estimated repair cost',
            style: textTheme.titleMedium?.copyWith(
              color: const Color(0xFF1A3A78),
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$minPrice - $maxPrice',
            style: textTheme.headlineMedium?.copyWith(
              color: const Color(0xFF21479A),
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Final price will be confirmed after inspection',
            style: textTheme.bodySmall?.copyWith(
              color: const Color(0xFF5E6C8B),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
    super.key,
  });

  final String label;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(20, 10, 20, 14),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: isLoading ? null : onPressed,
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
                BoxShadow(
                  color: Color(0x332F63E6),
                  blurRadius: 16,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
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

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Text(
      title,
      style: textTheme.titleLarge?.copyWith(
        color: const Color(0xFF132D63),
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _TrustPoints extends StatelessWidget {
  const _TrustPoints();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: const <Widget>[
        _TrustPointTile(icon: Icons.verified_user_rounded, text: 'No hidden charges'),
        SizedBox(height: 8),
        _TrustPointTile(icon: Icons.health_and_safety_rounded, text: 'Free diagnosis'),
        SizedBox(height: 8),
        _TrustPointTile(icon: Icons.payments_rounded, text: 'Pay only after repair'),
      ],
    );
  }
}

class _TrustPointTile extends StatelessWidget {
  const _TrustPointTile({required this.icon, required this.text});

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
        border: Border.all(color: const Color(0xFFDDE5FA)),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 20, color: const Color(0xFF315DFF)),
          const SizedBox(width: 10),
          Text(
            text,
            style: textTheme.bodyMedium?.copyWith(
              color: const Color(0xFF233C70),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class DetectedIssueData {
  const DetectedIssueData({
    required this.icon,
    required this.name,
    required this.confidence,
  });

  final IconData icon;
  final String name;
  final String confidence;
}

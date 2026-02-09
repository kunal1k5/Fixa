import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_interactive_card.dart';
import 'technician_job_details_screen.dart';

class TechnicianJobsScreen extends StatefulWidget {
  const TechnicianJobsScreen({super.key});

  @override
  State<TechnicianJobsScreen> createState() => _TechnicianJobsScreenState();
}

class _TechnicianJobsScreenState extends State<TechnicianJobsScreen> {
  static const List<TechnicianJob> _jobs = <TechnicianJob>[
    TechnicianJob(
      id: 'FIXA-RP-2026-0142',
      customerName: 'Rahul Mehta',
      deviceModel: 'iPhone 13',
      issue: 'Screen replacement',
      scheduledAt: 'Today, 3:00 PM',
      status: TechnicianJobStatus.assigned,
    ),
    TechnicianJob(
      id: 'FIXA-RP-2026-0141',
      customerName: 'Neha Jain',
      deviceModel: 'Samsung S23',
      issue: 'Battery issue',
      scheduledAt: 'Today, 5:15 PM',
      status: TechnicianJobStatus.pickedUp,
    ),
    TechnicianJob(
      id: 'FIXA-RP-2026-0140',
      customerName: 'Arjun Kapoor',
      deviceModel: 'OnePlus 11R',
      issue: 'Charging issue',
      scheduledAt: 'Today, 7:00 PM',
      status: TechnicianJobStatus.repairing,
    ),
  ];

  bool _showLoading = true;
  Timer? _loadingTimer;

  @override
  void initState() {
    super.initState();
    _loadingTimer = Timer(const Duration(milliseconds: 350), () {
      if (!mounted) return;
      setState(() => _showLoading = false);
    });
  }

  @override
  void dispose() {
    _loadingTimer?.cancel();
    super.dispose();
  }

  String _statusLabel(TechnicianJobStatus status) {
    switch (status) {
      case TechnicianJobStatus.assigned:
        return 'Assigned';
      case TechnicianJobStatus.pickedUp:
        return 'Picked Up';
      case TechnicianJobStatus.diagnosisCompleted:
        return 'Diagnosis';
      case TechnicianJobStatus.repairing:
        return 'Repairing';
      case TechnicianJobStatus.completed:
        return 'Completed';
    }
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          itemCount: _showLoading ? 4 : _jobs.length + 1,
          itemBuilder: (BuildContext context, int index) {
            if (index == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  'My Jobs',
                  style: textTheme.headlineSmall?.copyWith(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              );
            }

            if (_showLoading) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: const AppCardSkeleton(height: 112),
              );
            }

            final TechnicianJob item = _jobs[index - 1];
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: AppInteractiveCard(
                animated: true,
                delay: Duration(milliseconds: 60 + ((index - 1) * 55)),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => TechnicianJobDetailsScreen(job: item),
                    ),
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            '${item.deviceModel} | ${item.issue}',
                            style: textTheme.titleMedium?.copyWith(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            _statusLabel(item.status),
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Customer ${item.customerName}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.scheduledAt,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'View details',
                      style: textTheme.labelLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

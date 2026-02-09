import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';

class AdminTechnicianProfileScreen extends StatelessWidget {
  const AdminTechnicianProfileScreen({
    required this.name,
    required this.phone,
    required this.rating,
    required this.activeJobs,
    super.key,
  });

  final String name;
  final String phone;
  final String rating;
  final int activeJobs;

  static const List<_AssignedRepair> _assignedRepairs = <_AssignedRepair>[
    _AssignedRepair(
      repairId: 'FIXA-RP-2026-0142',
      device: 'iPhone 13',
      status: 'Repairing',
      eta: 'Today, 7:30 PM',
    ),
    _AssignedRepair(
      repairId: 'FIXA-RP-2026-0140',
      device: 'Samsung S23',
      status: 'Picked up',
      eta: 'Today, 9:10 PM',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Technician Profile')),
      body: SafeArea(
        top: false,
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                boxShadow: AppShadows.cardSoft,
              ),
              child: Row(
                children: <Widget>[
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: const Color(0x1A345DDE),
                    child: Text(
                      name.substring(0, 1),
                      style: textTheme.titleLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          name,
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          phone,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Rating $rating  |  Active jobs $activeJobs',
                          style: textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF7284A8),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    onPressed: () {},
                    icon: const Icon(Icons.call_outlined),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'Assigned repairs',
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 10),
            ..._assignedRepairs.map((_AssignedRepair item) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    border: Border.all(color: const Color(0xFFDDE6FA)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        item.repairId,
                        style: textTheme.labelMedium?.copyWith(
                          color: const Color(0xFF7D8FB2),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.device,
                        style: textTheme.titleSmall?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0x1A345DDE),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              item.status,
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            'ETA ${item.eta}',
                            style: textTheme.labelMedium?.copyWith(
                              color: const Color(0xFF6F82A8),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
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

class _AssignedRepair {
  const _AssignedRepair({
    required this.repairId,
    required this.device,
    required this.status,
    required this.eta,
  });

  final String repairId;
  final String device;
  final String status;
  final String eta;
}


import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/fade_slide_in.dart';

class AdminTechniciansScreen extends StatelessWidget {
  const AdminTechniciansScreen({super.key});

  static const List<_TechnicianData> _technicians = <_TechnicianData>[
    _TechnicianData(
      name: 'Amit Kumar',
      phone: '+91 98XXXXXX11',
      activeJobs: 3,
      availability: 'Available',
    ),
    _TechnicianData(
      name: 'Sana Khan',
      phone: '+91 98XXXXXX17',
      activeJobs: 5,
      availability: 'On Field',
    ),
    _TechnicianData(
      name: 'Rohit Verma',
      phone: '+91 98XXXXXX42',
      activeJobs: 1,
      availability: 'Available',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          itemCount: _technicians.length + 1,
          itemBuilder: (BuildContext context, int index) {
            if (index == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  'Technicians',
                  style: textTheme.headlineSmall?.copyWith(
                    color: const Color(0xFF132D63),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              );
            }

            final _TechnicianData item = _technicians[index - 1];
            return FadeSlideIn(
              delay: Duration(milliseconds: 60 + ((index - 1) * 70)),
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                    boxShadow: AppShadows.cardSoft,
                  ),
                  child: Row(
                    children: <Widget>[
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: const Color(0x1A345DDE),
                        child: Text(
                          item.name.substring(0, 1),
                          style: textTheme.titleMedium?.copyWith(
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
                              item.name,
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item.phone,
                              style: textTheme.bodySmall?.copyWith(
                                color: AppColors.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Active jobs: ${item.activeJobs}',
                              style: textTheme.labelMedium?.copyWith(
                                color: const Color(0xFF6E7FA4),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: item.availability == 'Available'
                              ? const Color(0x1A19B8A6)
                              : const Color(0x1A345DDE),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          item.availability,
                          style: textTheme.labelSmall?.copyWith(
                            color: item.availability == 'Available'
                                ? const Color(0xFF149B8C)
                                : AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _TechnicianData {
  const _TechnicianData({
    required this.name,
    required this.phone,
    required this.activeJobs,
    required this.availability,
  });

  final String name;
  final String phone;
  final int activeJobs;
  final String availability;
}

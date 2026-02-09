import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/pressable_scale.dart';

class AdminServicesManagementScreen extends StatefulWidget {
  const AdminServicesManagementScreen({super.key});

  @override
  State<AdminServicesManagementScreen> createState() =>
      _AdminServicesManagementScreenState();
}

class _AdminServicesManagementScreenState
    extends State<AdminServicesManagementScreen> {
  final List<_ServiceItem> _services = <_ServiceItem>[
    _ServiceItem(
      title: 'Screen Replacement',
      description: 'Display and glass replacement for damaged screens.',
      duration: '2-4 hours',
      isEnabled: true,
    ),
    _ServiceItem(
      title: 'Battery Replacement',
      description: 'Battery health check and safe battery replacement.',
      duration: '1-2 hours',
      isEnabled: true,
    ),
    _ServiceItem(
      title: 'Charging Port Repair',
      description: 'Port cleaning, testing and charging module replacement.',
      duration: '1-3 hours',
      isEnabled: true,
    ),
    _ServiceItem(
      title: 'Water Damage Repair',
      description: 'Internal cleaning and diagnostics for liquid damage.',
      duration: '4-8 hours',
      isEnabled: false,
    ),
  ];

  void _toggleService(int index, bool value) {
    HapticFeedback.selectionClick();
    setState(
      () => _services[index] = _services[index].copyWith(isEnabled: value),
    );
  }

  void _showActionMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$message (UI placeholder).')));
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Services Management')),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                itemCount: _services.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (BuildContext context, int index) {
                  final _ServiceItem item = _services[index];
                  return Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                      boxShadow: AppShadows.cardSoft,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                item.title,
                                style: textTheme.titleMedium?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            Switch.adaptive(
                              value: item.isEnabled,
                              onChanged: (bool value) =>
                                  _toggleService(index, value),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.description,
                          style: textTheme.bodySmall?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.35,
                          ),
                        ),
                        const SizedBox(height: 10),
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
                                'Duration ${item.duration}',
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const Spacer(),
                            TextButton.icon(
                              onPressed: () =>
                                  _showActionMessage('Edit service'),
                              icon: const Icon(Icons.edit_outlined, size: 18),
                              label: const Text('Edit'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: PressableScale(
                hapticFeedback: true,
                child: OutlinedButton.icon(
                  onPressed: () => _showActionMessage('Add new service'),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add New Service'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceItem {
  const _ServiceItem({
    required this.title,
    required this.description,
    required this.duration,
    required this.isEnabled,
  });

  final String title;
  final String description;
  final String duration;
  final bool isEnabled;

  _ServiceItem copyWith({
    String? title,
    String? description,
    String? duration,
    bool? isEnabled,
  }) {
    return _ServiceItem(
      title: title ?? this.title,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}

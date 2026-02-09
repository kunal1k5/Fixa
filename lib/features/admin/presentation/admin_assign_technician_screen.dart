import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/pressable_scale.dart';

class AdminAssignTechnicianScreen extends StatefulWidget {
  const AdminAssignTechnicianScreen({
    required this.requestId,
    required this.deviceModel,
    super.key,
  });

  final String requestId;
  final String deviceModel;

  @override
  State<AdminAssignTechnicianScreen> createState() =>
      _AdminAssignTechnicianScreenState();
}

class _AdminAssignTechnicianScreenState
    extends State<AdminAssignTechnicianScreen> {
  static const List<_TechnicianOption> _technicians = <_TechnicianOption>[
    _TechnicianOption(
      id: 'tech_1',
      name: 'Amit Kumar',
      rating: '4.8',
      activeJobs: 3,
      distance: '2.4 km away',
    ),
    _TechnicianOption(
      id: 'tech_2',
      name: 'Sana Khan',
      rating: '4.9',
      activeJobs: 4,
      distance: '3.1 km away',
    ),
    _TechnicianOption(
      id: 'tech_3',
      name: 'Rohit Verma',
      rating: '4.7',
      activeJobs: 2,
      distance: '1.8 km away',
    ),
  ];

  String? _selectedId;
  final TextEditingController _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  void _assignTechnician() {
    if (_selectedId == null) return;

    final _TechnicianOption selected = _technicians.firstWhere(
      (_TechnicianOption item) => item.id == _selectedId,
    );

    HapticFeedback.mediumImpact();
    Navigator.of(context).pop<String>(selected.name);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${selected.name} assigned (UI placeholder).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Assign Technician')),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                children: <Widget>[
                  Container(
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
                          'Request ${widget.requestId}',
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.deviceModel,
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Available technicians',
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ..._technicians.map((_TechnicianOption item) {
                    final bool selected = _selectedId == item.id;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSm,
                          ),
                          onTap: () {
                            HapticFeedback.selectionClick();
                            setState(() => _selectedId = item.id);
                          },
                          child: Ink(
                            padding: const EdgeInsets.all(AppSpacing.md),
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0x17345DDE)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusSm,
                              ),
                              border: Border.all(
                                color: selected
                                    ? AppColors.primary
                                    : const Color(0xFFDDE6FA),
                                width: selected ? 1.4 : 1,
                              ),
                              boxShadow: AppShadows.cardSoft,
                            ),
                            child: Row(
                              children: <Widget>[
                                Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(
                                    color: const Color(0x1A345DDE),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Center(
                                    child: Text(
                                      item.name.substring(0, 1),
                                      style: textTheme.titleMedium?.copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        item.name,
                                        style: textTheme.titleSmall?.copyWith(
                                          color: AppColors.textPrimary,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Rating ${item.rating}  |  Active jobs ${item.activeJobs}',
                                        style: textTheme.bodySmall?.copyWith(
                                          color: AppColors.textSecondary,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        item.distance,
                                        style: textTheme.bodySmall?.copyWith(
                                          color: const Color(0xFF7588B0),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  selected
                                      ? Icons.check_circle_rounded
                                      : Icons.radio_button_unchecked_rounded,
                                  color: selected
                                      ? AppColors.primary
                                      : const Color(0xFF9AA9C8),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _noteController,
                    minLines: 2,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Assignment note (optional)',
                      hintText: 'Add pickup instruction or priority...',
                    ),
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(20, 8, 20, 14),
              child: PressableScale(
                enabled: _selectedId != null,
                hapticFeedback: true,
                child: FilledButton(
                  onPressed: _selectedId == null ? null : _assignTechnician,
                  child: const Text('Assign Technician'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TechnicianOption {
  const _TechnicianOption({
    required this.id,
    required this.name,
    required this.rating,
    required this.activeJobs,
    required this.distance,
  });

  final String id;
  final String name;
  final String rating;
  final int activeJobs;
  final String distance;
}


import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/widgets/pressable_scale.dart';

class AdminPricingManagementScreen extends StatefulWidget {
  const AdminPricingManagementScreen({super.key});

  @override
  State<AdminPricingManagementScreen> createState() =>
      _AdminPricingManagementScreenState();
}

class _AdminPricingManagementScreenState
    extends State<AdminPricingManagementScreen> {
  final List<_PricingItem> _pricing = <_PricingItem>[
    _PricingItem(service: 'Screen Replacement', minPrice: 1800, maxPrice: 4200),
    _PricingItem(
      service: 'Battery Replacement',
      minPrice: 1200,
      maxPrice: 2600,
    ),
    _PricingItem(
      service: 'Charging Port Repair',
      minPrice: 900,
      maxPrice: 2200,
    ),
    _PricingItem(service: 'Speaker Repair', minPrice: 700, maxPrice: 1900),
    _PricingItem(
      service: 'Water Damage Repair',
      minPrice: 1600,
      maxPrice: 4800,
    ),
  ];

  Future<void> _editPricing(_PricingItem item) async {
    final TextEditingController minController = TextEditingController(
      text: item.minPrice.toString(),
    );
    final TextEditingController maxController = TextEditingController(
      text: item.maxPrice.toString(),
    );

    final _PricingItem? updated = await showDialog<_PricingItem>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Edit ${item.service}'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: minController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Min price (Rs)'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: maxController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Max price (Rs)'),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final int? min = int.tryParse(minController.text.trim());
                final int? max = int.tryParse(maxController.text.trim());
                if (min == null || max == null || min > max) return;
                Navigator.of(context).pop(
                  _PricingItem(
                    service: item.service,
                    minPrice: min,
                    maxPrice: max,
                  ),
                );
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    minController.dispose();
    maxController.dispose();

    if (updated == null) return;
    setState(() {
      final int index = _pricing.indexOf(item);
      if (index != -1) _pricing[index] = updated;
    });
  }

  void _savePricing() {
    HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pricing updated (UI placeholder).')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Pricing Management')),
      body: SafeArea(
        top: false,
        child: Column(
          children: <Widget>[
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                itemCount: _pricing.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (BuildContext context, int index) {
                  final _PricingItem item = _pricing[index];
                  return Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                      boxShadow: AppShadows.cardSoft,
                    ),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                item.service,
                                style: textTheme.titleSmall?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Rs ${item.minPrice} - Rs ${item.maxPrice}',
                                style: textTheme.bodyMedium?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'AI estimate range used before inspection',
                                style: textTheme.bodySmall?.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton.filledTonal(
                          onPressed: () => _editPricing(item),
                          icon: const Icon(Icons.edit_outlined),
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
                child: FilledButton(
                  onPressed: _savePricing,
                  child: const Text('Save Pricing Updates'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PricingItem {
  const _PricingItem({
    required this.service,
    required this.minPrice,
    required this.maxPrice,
  });

  final String service;
  final int minPrice;
  final int maxPrice;
}

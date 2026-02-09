import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  static const List<_ServiceItem> _services = <_ServiceItem>[
    _ServiceItem(
      icon: Icons.phone_iphone_rounded,
      title: 'Screen Replacement',
      description: 'Cracked glass and display panel replacement by certified technicians.',
    ),
    _ServiceItem(
      icon: Icons.battery_charging_full_rounded,
      title: 'Battery Replacement',
      description: 'Restore battery health and performance for day-long reliability.',
    ),
    _ServiceItem(
      icon: Icons.usb_rounded,
      title: 'Charging Port Repair',
      description: 'Fix loose connectors and charging port issues with precision cleaning.',
    ),
    _ServiceItem(
      icon: Icons.volume_up_rounded,
      title: 'Speaker Repair',
      description: 'Resolve low volume, crackling, and audio output hardware problems.',
    ),
    _ServiceItem(
      icon: Icons.water_drop_rounded,
      title: 'Water Damage Repair',
      description: 'Deep diagnostics and component-level restoration for liquid exposure.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Services')),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          itemCount: _services.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (BuildContext context, int index) {
            final _ServiceItem item = _services[index];

            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: const Color(0xFFDDE6FA)),
                boxShadow: const <BoxShadow>[
                  BoxShadow(color: Color(0x12102B7A), blurRadius: 10, offset: Offset(0, 5)),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0x1A345DDE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(item.icon, color: AppColors.primary, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          item.title,
                          style: textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF1E376A),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.description,
                          style: textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF61739A),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ServiceItem {
  const _ServiceItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

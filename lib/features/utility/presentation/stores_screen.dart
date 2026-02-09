import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

class StoresScreen extends StatelessWidget {
  const StoresScreen({super.key});

  static const List<_StoreData> _stores = <_StoreData>[
    _StoreData(
      city: 'Bengaluru',
      address: '12, Residency Road, Ashok Nagar, Bengaluru, Karnataka 560025',
    ),
    _StoreData(
      city: 'Delhi',
      address: 'C-14, Lajpat Nagar II, New Delhi, Delhi 110024',
    ),
    _StoreData(
      city: 'Mumbai',
      address: 'Shop 8, Linking Road, Bandra West, Mumbai, Maharashtra 400050',
    ),
    _StoreData(
      city: 'Hyderabad',
      address: '3-6-89, Himayat Nagar, Hyderabad, Telangana 500029',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Stores')),
      body: SafeArea(
        top: false,
        child: ListView.separated(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          itemCount: _stores.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (BuildContext context, int index) {
            final _StoreData store = _stores[index];

            return Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                border: Border.all(color: const Color(0xFFDDE6FA)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: const Color(0x1A345DDE),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.location_on_rounded, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          store.city,
                          style: textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF1E376A),
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          store.address,
                          style: textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFF61739A),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // UI-only map action.
                    },
                    icon: const Icon(Icons.map_outlined),
                    color: AppColors.primary,
                    tooltip: 'Open map',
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

class _StoreData {
  const _StoreData({
    required this.city,
    required this.address,
  });

  final String city;
  final String address;
}

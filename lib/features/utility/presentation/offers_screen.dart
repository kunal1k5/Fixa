import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

class OffersScreen extends StatelessWidget {
  const OffersScreen({super.key});

  static const List<_OfferData> _offers = <_OfferData>[
    _OfferData(
      title: 'Up to 20% off on Screen Replacement',
      validity: 'Valid till March 31, 2026',
      imageUrl:
          'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?auto=format&fit=crop&w=900&q=80',
    ),
    _OfferData(
      title: 'Free Pickup on Battery Repairs',
      validity: 'Valid till April 15, 2026',
      imageUrl:
          'https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=900',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final bool hasOffers = _offers.isNotEmpty;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Offers')),
      body: SafeArea(
        top: false,
        child: hasOffers
            ? ListView.separated(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                itemCount: _offers.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (BuildContext context, int index) {
                  final _OfferData offer = _offers[index];
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                      boxShadow: const <BoxShadow>[
                        BoxShadow(color: Color(0x12102B7A), blurRadius: 10, offset: Offset(0, 5)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        ClipRRect(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(AppSpacing.radiusSm),
                            topRight: Radius.circular(AppSpacing.radiusSm),
                          ),
                          child: SizedBox(
                            width: double.infinity,
                            height: 140,
                            child: Image.network(
                              offer.imageUrl,
                              fit: BoxFit.cover,
                              loadingBuilder:
                                  (BuildContext context, Widget child, ImageChunkEvent? progress) {
                                if (progress == null) return child;
                                return Container(color: const Color(0xFFE9EFFD));
                              },
                              errorBuilder: (_, __, ___) => Container(color: const Color(0xFFE9EFFD)),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                offer.title,
                                style: textTheme.titleMedium?.copyWith(
                                  color: const Color(0xFF1E376A),
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                offer.validity,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: const Color(0xFF5F729A),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              )
            : Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: const Color(0x1A345DDE),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Icon(Icons.local_offer_outlined, size: 36, color: AppColors.primary),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'No offers available right now',
                        style: textTheme.titleMedium?.copyWith(
                          color: const Color(0xFF1E376A),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'New offers will appear here soon.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(color: const Color(0xFF60739B)),
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

class _OfferData {
  const _OfferData({
    required this.title,
    required this.validity,
    required this.imageUrl,
  });

  final String title;
  final String validity;
  final String imageUrl;
}

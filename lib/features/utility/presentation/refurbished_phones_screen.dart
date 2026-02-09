import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/theme/spacing_constants.dart';

class RefurbishedPhonesScreen extends StatelessWidget {
  const RefurbishedPhonesScreen({super.key});

  static const List<_PhoneItem> _phones = <_PhoneItem>[
    _PhoneItem(
      model: 'iPhone 12',
      price: 'Rs 36,999',
      condition: 'Excellent',
      imageUrl:
          'https://images.unsplash.com/photo-1603899122634-f086ca5f5ddd?auto=format&fit=crop&w=700&q=80',
    ),
    _PhoneItem(
      model: 'Samsung S22',
      price: 'Rs 33,499',
      condition: 'Very Good',
      imageUrl:
          'https://images.unsplash.com/photo-1610945265064-0e34e5519bbf?auto=format&fit=crop&w=700&q=80',
    ),
    _PhoneItem(
      model: 'OnePlus 11R',
      price: 'Rs 29,999',
      condition: 'Good',
      imageUrl:
          'https://images.pexels.com/photos/404280/pexels-photo-404280.jpeg?auto=compress&cs=tinysrgb&w=700',
    ),
    _PhoneItem(
      model: 'Redmi Note 13',
      price: 'Rs 16,499',
      condition: 'Excellent',
      imageUrl:
          'https://images.pexels.com/photos/607812/pexels-photo-607812.jpeg?auto=compress&cs=tinysrgb&w=700',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      appBar: AppBar(title: const Text('Refurbished Phones')),
      body: SafeArea(
        top: false,
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          itemCount: _phones.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (BuildContext context, int index) {
            final _PhoneItem phone = _phones[index];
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
                      height: 128,
                      child: Image.network(
                        phone.imageUrl,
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
                    padding: const EdgeInsets.fromLTRB(10, 10, 10, 0),
                    child: Text(
                      phone.model,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF1E376A),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 6, 10, 0),
                    child: Text(
                      phone.price,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0x1A345DDE),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        phone.condition,
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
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

class _PhoneItem {
  const _PhoneItem({
    required this.model,
    required this.price,
    required this.condition,
    required this.imageUrl,
  });

  final String model;
  final String price;
  final String condition;
  final String imageUrl;
}

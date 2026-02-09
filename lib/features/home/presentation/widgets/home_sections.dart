import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomerHomeSections extends StatelessWidget {
  const CustomerHomeSections({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hi, Guest', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Let\'s fix your device today.', style: theme.textTheme.bodyMedium),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => context.go('/repairs/create'),
                        icon: const Icon(Icons.add_circle_outline),
                        label: const Text('Book Repair'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => context.go('/repairs/my'),
                        icon: const Icon(Icons.history),
                        label: const Text('My Repairs'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text('Quick issues', style: theme.textTheme.titleMedium),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 110,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: const [
                _IssueChipCard(icon: Icons.phone_iphone, label: 'Screen crack'),
                _IssueChipCard(icon: Icons.battery_full, label: 'Battery issue'),
                _IssueChipCard(icon: Icons.water_drop, label: 'Water damage'),
                _IssueChipCard(icon: Icons.volume_up, label: 'Speaker issue'),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text('Active repairs', style: theme.textTheme.titleMedium),
          ),
        ),
        SliverList.builder(
          itemCount: 2,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  title: const Text('Samsung Galaxy S22'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      const Text('Issue: Screen & battery'),
                      const SizedBox(height: 4),
                      Text('Status: Picked up', style: theme.textTheme.bodySmall),
                    ],
                  ),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text('₹ 4,500'),
                      SizedBox(height: 4),
                      Text('ETA 3h', style: TextStyle(fontSize: 11)),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Offers for you', style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: const Icon(Icons.local_offer_outlined),
                    ),
                    title: const Text('Flat 20% off on screen repairs'),
                    subtitle: const Text('Valid till 31st Dec · Auto applied'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _IssueChipCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _IssueChipCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: 140,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: theme.colorScheme.surfaceContainerHighest,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24),
          const SizedBox(height: 8),
          Text(label, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

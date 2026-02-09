import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreateRepairRequestScreen extends ConsumerWidget {
  const CreateRepairRequestScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book a Repair')),
      body: const Center(
        child: Text('Create repair request form goes here'),
      ),
    );
  }
}

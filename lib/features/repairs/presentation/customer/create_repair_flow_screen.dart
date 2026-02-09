import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/spacing_constants.dart';
import '../../../../core/widgets/pressable_scale.dart';
import 'book_repair_step2_issue_screen.dart';

class CreateRepairFlowScreen extends StatefulWidget {
  const CreateRepairFlowScreen({super.key});

  @override
  State<CreateRepairFlowScreen> createState() => _CreateRepairFlowScreenState();
}

class _CreateRepairFlowScreenState extends State<CreateRepairFlowScreen> {
  static const List<_BrandData> _brands = <_BrandData>[
    _BrandData(name: 'Apple', icon: Icons.phone_iphone_rounded),
    _BrandData(name: 'Samsung', icon: Icons.smartphone_rounded),
    _BrandData(name: 'Xiaomi', icon: Icons.phone_android_rounded),
    _BrandData(name: 'OnePlus', icon: Icons.devices_rounded),
    _BrandData(name: 'Vivo', icon: Icons.stay_current_portrait_rounded),
    _BrandData(name: 'Oppo', icon: Icons.tablet_android_rounded),
  ];

  static const Map<String, List<String>>
  _modelsByBrand = <String, List<String>>{
    'Apple': <String>['iPhone 11', 'iPhone 12', 'iPhone 13', 'iPhone 14'],
    'Samsung': <String>['Galaxy S21', 'Galaxy S22', 'Galaxy S23', 'Galaxy A54'],
    'Xiaomi': <String>[
      'Redmi Note 12',
      'Redmi Note 13',
      'Xiaomi 13',
      'Poco X5',
    ],
    'OnePlus': <String>[
      'OnePlus 9',
      'OnePlus 10R',
      'OnePlus 11R',
      'OnePlus 12',
    ],
    'Vivo': <String>['Vivo V27', 'Vivo V29', 'Vivo X90', 'Vivo T2'],
    'Oppo': <String>['Oppo Reno 10', 'Oppo Reno 11', 'Oppo F23', 'Oppo A78'],
  };

  String? _selectedBrand;
  String? _selectedModel;

  void _onBrandSelected(String brandName) {
    HapticFeedback.selectionClick();
    setState(() {
      _selectedBrand = brandName;
      _selectedModel = null;
    });
  }

  void _onModelSelected(String modelName) {
    HapticFeedback.selectionClick();
    setState(() => _selectedModel = modelName);
  }

  void _onContinue() {
    if (_selectedBrand == null || _selectedModel == null) return;
    HapticFeedback.mediumImpact();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BookRepairStep2IssueScreen(
          deviceName: '${_selectedBrand!} ${_selectedModel!}',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;
    final List<String> models = _selectedBrand == null
        ? const <String>[]
        : _modelsByBrand[_selectedBrand!] ?? <String>[];

    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const _StepHeader(step: 1, totalSteps: 4),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.md,
                  AppSpacing.lg,
                ),
                children: <Widget>[
                  Text(
                    'Select your phone',
                    style: textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF132D63),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Choose your device to continue',
                    style: textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF5E6C8B),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Text(
                    'Popular brands',
                    style: textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF1E376A),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _brands.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: AppSpacing.sm,
                          crossAxisSpacing: AppSpacing.sm,
                          childAspectRatio: 2.0,
                        ),
                    itemBuilder: (BuildContext context, int index) {
                      final _BrandData brand = _brands[index];
                      return BrandCard(
                        name: brand.name,
                        icon: brand.icon,
                        isSelected: _selectedBrand == brand.name,
                        onTap: () => _onBrandSelected(brand.name),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    child: _selectedBrand == null
                        ? const _ModelHintCard(
                            key: ValueKey<String>('model-hint'),
                          )
                        : ModelList(
                            key: ValueKey<String>(_selectedBrand!),
                            brandName: _selectedBrand!,
                            models: models,
                            selectedModel: _selectedModel,
                            onModelSelected: _onModelSelected,
                          ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.xs,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Color(0x120F266A),
                    blurRadius: 14,
                    offset: Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: PrimaryButton(
                  label: 'Continue',
                  onPressed: _selectedModel == null ? null : _onContinue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  const _StepHeader({required this.step, required this.totalSteps});

  final int step;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.md,
        0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            'Step $step of $totalSteps',
            style: textTheme.labelLarge?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: step / totalSteps,
              minHeight: 8,
              backgroundColor: const Color(0xFFDCE5FB),
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BrandCard extends StatelessWidget {
  const BrandCard({
    required this.name,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  final String name;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 170),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0x14345DDE) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isSelected ? AppColors.primary : const Color(0xFFDDE6FA),
              width: isSelected ? 1.4 : 1,
            ),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x10102B7A),
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : const Color(0x1A345DDE),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: isSelected ? Colors.white : AppColors.primary,
                  size: 20,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    color: const Color(0xFF1E376A),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (isSelected)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppColors.primary,
                  size: 18,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class ModelList extends StatelessWidget {
  const ModelList({
    required this.brandName,
    required this.models,
    required this.selectedModel,
    required this.onModelSelected,
    super.key,
  });

  final String brandName;
  final List<String> models;
  final String? selectedModel;
  final ValueChanged<String> onModelSelected;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.sm,
        AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE6FA)),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x12102B7A),
            blurRadius: 12,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xs,
              AppSpacing.xs,
              AppSpacing.xs,
              AppSpacing.sm,
            ),
            child: Text(
              '$brandName models',
              style: textTheme.titleMedium?.copyWith(
                color: const Color(0xFF203B6E),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 220),
            child: Scrollbar(
              thumbVisibility: true,
              radius: const Radius.circular(999),
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                shrinkWrap: true,
                itemCount: models.length,
                separatorBuilder: (_, __) =>
                    const SizedBox(height: AppSpacing.xs),
                itemBuilder: (BuildContext context, int index) {
                  final String modelName = models[index];
                  final bool isSelected = modelName == selectedModel;

                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
                      onTap: () => onModelSelected(modelName),
                      child: Ink(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.sm,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0x17345DDE)
                              : const Color(0xFFF8FAFF),
                          borderRadius: BorderRadius.circular(
                            AppSpacing.radiusSm,
                          ),
                          border: Border.all(
                            color: isSelected
                                ? AppColors.primary
                                : const Color(0xFFDDE6FA),
                            width: isSelected ? 1.3 : 1,
                          ),
                        ),
                        child: Row(
                          children: <Widget>[
                            Expanded(
                              child: Text(
                                modelName,
                                style: textTheme.bodyMedium?.copyWith(
                                  color: const Color(0xFF223F75),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            if (isSelected)
                              const Icon(
                                Icons.check_rounded,
                                color: AppColors.primary,
                                size: 20,
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: onPressed == null ? 0.55 : 1,
      child: SizedBox(
        width: double.infinity,
        height: AppSpacing.buttonHeight,
        child: PressableScale(
          enabled: onPressed != null,
          hapticFeedback: true,
          child: FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppSpacing.radius),
              ),
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}

class _ModelHintCard extends StatelessWidget {
  const _ModelHintCard({super.key});

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFDDE6FA)),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0x1A345DDE),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.touch_app_rounded,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'Select a brand to view available models.',
              style: textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF60739B),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandData {
  const _BrandData({required this.name, required this.icon});

  final String name;
  final IconData icon;
}

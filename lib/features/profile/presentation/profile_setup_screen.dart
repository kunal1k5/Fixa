import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen>
    with SingleTickerProviderStateMixin {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _pincodeController = TextEditingController();

  late final AnimationController _fadeController;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  bool _showValidation = false;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOutCubic,
    ));
    _fadeController.forward();

    _nameController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pincodeController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  bool get _isNameValid => _nameController.text.trim().isNotEmpty;

  void _onContinuePressed() {
    if (!_isNameValid) {
      setState(() => _showValidation = true);
      return;
    }
    context.go('/home');
  }

  void _onSkipPressed() {
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [Color(0xFF081127), Color(0xFF111C38), Color(0xFF15244A)]
                : const [Color(0xFFF8FAFF), Color(0xFFF0F4FF), Color(0xFFE7EEFF)],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isWide = constraints.maxWidth >= 700;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isWide ? 620 : 500),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _ProgressHeader(textTheme: textTheme),
                            const SizedBox(height: 18),
                            Expanded(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.fromLTRB(22, 24, 22, 18),
                                decoration: BoxDecoration(
                                  color: isDark ? const Color(0xFF0F1B37) : Colors.white,
                                  borderRadius: BorderRadius.circular(24),
                                  boxShadow: [
                                    BoxShadow(
                                      color: isDark
                                          ? Colors.black.withValues(alpha: 0.24)
                                          : const Color(0x1A102B7A),
                                      blurRadius: 28,
                                      offset: const Offset(0, 14),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Set up your profile',
                                      style: textTheme.headlineSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                        color: isDark ? Colors.white : const Color(0xFF0E1B3E),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'This helps us serve you better',
                                      style: textTheme.bodyMedium?.copyWith(
                                        color: isDark
                                            ? Colors.white70
                                            : const Color(0xFF55668A),
                                        height: 1.35,
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Expanded(
                                      child: SingleChildScrollView(
                                        child: ProfileForm(
                                          nameController: _nameController,
                                          emailController: _emailController,
                                          addressController: _addressController,
                                          cityController: _cityController,
                                          pincodeController: _pincodeController,
                                          showValidation: _showValidation,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    const Divider(height: 1, color: Color(0xFFDDE5FF)),
                                    const SizedBox(height: 14),
                                    PrimaryButton(
                                      label: 'Continue',
                                      isEnabled: _isNameValid,
                                      onPressed: _onContinuePressed,
                                    ),
                                    const SizedBox(height: 6),
                                    Center(
                                      child: TextButton(
                                        onPressed: _onSkipPressed,
                                        child: Text(
                                          'Skip for now',
                                          style: textTheme.labelLarge?.copyWith(
                                            color: const Color(0xFF315DFF),
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Step 1 of 3',
              style: textTheme.labelLarge?.copyWith(
                color: const Color(0xFF315DFF),
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: const LinearProgressIndicator(
            value: 1 / 3,
            minHeight: 8,
            backgroundColor: Color(0xFFDDE5FF),
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF315DFF)),
          ),
        ),
      ],
    );
  }
}

class ProfileForm extends StatelessWidget {
  const ProfileForm({
    required this.nameController,
    required this.emailController,
    required this.addressController,
    required this.cityController,
    required this.pincodeController,
    required this.showValidation,
    super.key,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController addressController;
  final TextEditingController cityController;
  final TextEditingController pincodeController;
  final bool showValidation;

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return Column(
      children: [
        _AnimatedInputField(
          controller: nameController,
          label: 'Full Name',
          hintText: 'Enter your full name',
          textInputAction: TextInputAction.next,
          errorText: showValidation && nameController.text.trim().isEmpty
              ? 'Name is required'
              : null,
        ),
        const SizedBox(height: 14),
        _AnimatedInputField(
          controller: emailController,
          label: 'Email (optional)',
          hintText: 'you@example.com',
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          errorText: showValidation &&
                  emailController.text.trim().isNotEmpty &&
                  !emailController.text.contains('@')
              ? 'Enter a valid email'
              : null,
        ),
        const SizedBox(height: 14),
        _AnimatedInputField(
          controller: addressController,
          label: 'Address (optional)',
          hintText: 'House / Street / Landmark',
          minLines: 3,
          maxLines: 4,
          textInputAction: TextInputAction.newline,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              flex: 3,
              child: _AnimatedInputField(
                controller: cityController,
                label: 'City',
                hintText: 'Mumbai',
                textInputAction: TextInputAction.next,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: _AnimatedInputField(
                controller: pincodeController,
                label: 'Pincode',
                hintText: '400001',
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                errorText: showValidation &&
                        pincodeController.text.trim().isNotEmpty &&
                        pincodeController.text.trim().length < 6
                    ? 'Invalid'
                    : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            'Only your name is required. You can update other details later.',
            style: textTheme.bodySmall?.copyWith(color: const Color(0xFF6A7894)),
          ),
        ),
      ],
    );
  }
}

class _AnimatedInputField extends StatefulWidget {
  const _AnimatedInputField({
    required this.controller,
    required this.label,
    required this.hintText,
    this.keyboardType,
    this.textInputAction,
    this.minLines,
    this.maxLines = 1,
    this.errorText,
  });

  final TextEditingController controller;
  final String label;
  final String hintText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int? minLines;
  final int maxLines;
  final String? errorText;

  @override
  State<_AnimatedInputField> createState() => _AnimatedInputFieldState();
}

class _AnimatedInputFieldState extends State<_AnimatedInputField> {
  late final FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode()..addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = _focusNode.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: isFocused
            ? const [
                BoxShadow(
                  color: Color(0x1F315DFF),
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: _focusNode,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        minLines: widget.minLines,
        maxLines: widget.maxLines,
        style: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: const Color(0xFF1A3368),
        ),
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: widget.hintText,
          errorText: widget.errorText,
          filled: true,
          fillColor: isFocused ? const Color(0xFFF6F9FF) : const Color(0xFFF8FAFF),
          labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
          hintStyle: GoogleFonts.inter(color: const Color(0xFF93A0BC)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFDCE5FF)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFDCE5FF)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFF315DFF), width: 1.6),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFDD3C50)),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: Color(0xFFDD3C50), width: 1.5),
          ),
        ),
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.isEnabled,
    required this.onPressed,
    super.key,
  });

  final String label;
  final bool isEnabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: isEnabled ? 1 : 0.55,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isEnabled ? onPressed : null,
          borderRadius: BorderRadius.circular(22),
          child: Ink(
            height: 58,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [Color(0xFF2D63FF), Color(0xFF5378FF)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x332D63FF),
                  blurRadius: 16,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Center(
              child: Text(
                label,
                style: textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

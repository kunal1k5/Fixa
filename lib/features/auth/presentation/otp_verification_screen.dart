import 'dart:async';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';

class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  static const int _otpLength = 6;
  static const int _resendSeconds = 30;

  final List<TextEditingController> _controllers = List.generate(
    _otpLength,
    (_) => TextEditingController(),
  );

  final List<FocusNode> _focusNodes = List.generate(
    _otpLength,
    (_) => FocusNode(),
  );

  Timer? _resendTimer;
  int _secondsLeft = _resendSeconds;
  bool _isLoading = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    for (final controller in _controllers) {
      controller.dispose();
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _startResendTimer() {
    _resendTimer?.cancel();
    _secondsLeft = _resendSeconds;

    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      if (_secondsLeft <= 1) {
        timer.cancel();
        setState(() => _secondsLeft = 0);
      } else {
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  bool get _isOtpComplete => _controllers.every((controller) => controller.text.length == 1);
  String get _otpValue => _controllers.map((controller) => controller.text).join();

  Future<void> _onVerifyPressed() async {
    if (!_isOtpComplete || _isLoading) return;

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    // Placeholder loading to preview production-like UX.
    await Future<void>.delayed(const Duration(milliseconds: 1100));

    if (!mounted) return;
    if (_otpValue == '123456') {
      context.go('/profile/setup');
      return;
    }

    setState(() {
      _isLoading = false;
      _errorText = 'Invalid OTP. Please try again.';
    });
  }

  void _onOtpChanged(int index, String value) {
    if (value.length > 1) {
      _controllers[index].text = value.substring(value.length - 1);
      _controllers[index].selection = const TextSelection.collapsed(offset: 1);
    }

    if (value.isNotEmpty && index < _otpLength - 1) {
      _focusNodes[index + 1].requestFocus();
    }

    if (_errorText != null) {
      setState(() => _errorText = null);
    } else {
      setState(() {});
    }
  }

  void _onOtpBackspace(int index) {
    if (_controllers[index].text.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
      _controllers[index - 1].clear();
    }

    if (_errorText != null) {
      setState(() => _errorText = null);
    } else {
      setState(() {});
    }
  }

  void _onResendPressed() {
    if (_secondsLeft > 0) return;

    for (final controller in _controllers) {
      controller.clear();
    }
    _focusNodes.first.requestFocus();

    setState(() {
      _errorText = null;
    });
    _startResendTimer();
  }

  String _formattedTimer(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.interTextTheme(Theme.of(context).textTheme);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : const Color(0xFF0E1B3E);
    final subtitleColor = isDark ? Colors.white70 : const Color(0xFF55668A);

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
              final isTablet = constraints.maxWidth >= 700;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isTablet ? 560 : 460),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                    child: Column(
                      children: [
                        _TopBar(textTheme: textTheme),
                        const SizedBox(height: 22),
                        Expanded(
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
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
                                  'Verify your phone number',
                                  style: textTheme.headlineSmall?.copyWith(
                                    color: titleColor,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'We\'ve sent a 6-digit code to +91 XXXXXXXX',
                                  style: textTheme.bodyMedium?.copyWith(
                                    color: subtitleColor,
                                    height: 1.4,
                                  ),
                                ),
                                const SizedBox(height: 28),
                                OtpInputWidget(
                                  controllers: _controllers,
                                  focusNodes: _focusNodes,
                                  onChanged: _onOtpChanged,
                                  onBackspace: _onOtpBackspace,
                                ),
                                const SizedBox(height: 14),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  child: _errorText == null
                                      ? const SizedBox(height: 20)
                                      : Padding(
                                          padding: const EdgeInsets.only(left: 2),
                                          child: Text(
                                            _errorText!,
                                            key: ValueKey<String>(_errorText!),
                                            style: textTheme.bodySmall?.copyWith(
                                              color: const Color(0xFFDD3C50),
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                ),
                                const Spacer(),
                                PrimaryButton(
                                  label: 'Verify & Continue',
                                  isEnabled: _isOtpComplete && !_isLoading,
                                  isLoading: _isLoading,
                                  onPressed: _onVerifyPressed,
                                ),
                                const SizedBox(height: 18),
                                Center(
                                  child: TextButton(
                                    onPressed: _secondsLeft == 0 ? _onResendPressed : null,
                                    child: Text(
                                      _secondsLeft == 0
                                          ? 'Resend OTP'
                                          : 'Resend OTP in ${_formattedTimer(_secondsLeft)}',
                                      style: textTheme.labelLarge?.copyWith(
                                        color: _secondsLeft == 0
                                            ? const Color(0xFF315DFF)
                                            : subtitleColor,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                Center(
                                  child: TextButton(
                                    onPressed: () => context.go('/login'),
                                    child: Text(
                                      'Change phone number',
                                      style: textTheme.labelLarge?.copyWith(
                                        color: const Color(0xFF315DFF),
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Center(
                                  child: Text(
                                    'Need help? Contact FIXA support.',
                                    style: textTheme.bodySmall?.copyWith(color: subtitleColor),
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
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.textTheme});

  final TextTheme textTheme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton.filledTonal(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/login');
            }
          },
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0x1A315DFF),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.build_circle_rounded, color: Color(0xFF315DFF), size: 18),
              const SizedBox(width: 6),
              Text(
                'FIXA',
                style: textTheme.labelLarge?.copyWith(
                  color: const Color(0xFF315DFF),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class OtpInputWidget extends StatelessWidget {
  const OtpInputWidget({
    required this.controllers,
    required this.focusNodes,
    required this.onChanged,
    required this.onBackspace,
    super.key,
  });

  final List<TextEditingController> controllers;
  final List<FocusNode> focusNodes;
  final void Function(int index, String value) onChanged;
  final void Function(int index) onBackspace;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(controllers.length, (index) {
        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: index == controllers.length - 1 ? 0 : 8),
            child: _OtpDigitField(
              controller: controllers[index],
              focusNode: focusNodes[index],
              onChanged: (value) => onChanged(index, value),
              onBackspace: () => onBackspace(index),
            ),
          ),
        );
      }),
    );
  }
}

class _OtpDigitField extends StatefulWidget {
  const _OtpDigitField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onBackspace,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onBackspace;

  @override
  State<_OtpDigitField> createState() => _OtpDigitFieldState();
}

class _OtpDigitFieldState extends State<_OtpDigitField> {
  @override
  void initState() {
    super.initState();
    widget.focusNode.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    widget.focusNode.removeListener(_onFocusChanged);
    super.dispose();
  }

  void _onFocusChanged() {
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final bool isFocused = widget.focusNode.hasFocus;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: isFocused
            ? const LinearGradient(
                colors: [Color(0xFFEAF0FF), Color(0xFFF6F9FF)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              )
            : null,
        color: isFocused ? null : const Color(0xFFF8FAFF),
        border: Border.all(
          color: isFocused ? const Color(0xFF315DFF) : const Color(0xFFDCE5FF),
          width: isFocused ? 1.6 : 1.2,
        ),
        boxShadow: isFocused
            ? const [
                BoxShadow(
                  color: Color(0x33315DFF),
                  blurRadius: 14,
                  offset: Offset(0, 6),
                ),
              ]
            : null,
      ),
      child: TextField(
        controller: widget.controller,
        focusNode: widget.focusNode,
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: GoogleFonts.inter(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: const Color(0xFF15244A),
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        onChanged: (value) {
          widget.onChanged(value);
          if (value.isEmpty) {
            widget.onBackspace();
          }
        },
        onTapOutside: (_) => FocusScope.of(context).unfocus(),
        onSubmitted: (_) => FocusScope.of(context).nextFocus(),
        onEditingComplete: () {},
      ),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton({
    required this.label,
    required this.isEnabled,
    required this.isLoading,
    required this.onPressed,
    super.key,
  });

  final String label;
  final bool isEnabled;
  final bool isLoading;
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
              child: isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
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

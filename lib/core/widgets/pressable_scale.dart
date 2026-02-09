import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/motion.dart';

class PressableScale extends StatefulWidget {
  const PressableScale({
    required this.child,
    this.enabled = true,
    this.scaleDown = 0.97,
    this.hapticFeedback = false,
    super.key,
  });

  final Widget child;
  final bool enabled;
  final double scaleDown;
  final bool hapticFeedback;

  @override
  State<PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<PressableScale> {
  double _scale = 1;

  void _setPressed(bool pressed) {
    if (!widget.enabled) return;
    if (pressed && widget.hapticFeedback) {
      HapticFeedback.selectionClick();
    }
    setState(() => _scale = pressed ? widget.scaleDown : 1);
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: (_) => _setPressed(true),
      onPointerUp: (_) => _setPressed(false),
      onPointerCancel: (_) => _setPressed(false),
      child: AnimatedScale(
        scale: _scale,
        duration: AppMotion.tap,
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

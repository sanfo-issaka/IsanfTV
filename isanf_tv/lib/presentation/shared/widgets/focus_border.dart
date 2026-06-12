import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class FocusBorder extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double borderRadius;
  final bool autofocus;

  const FocusBorder({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadius = 8,
    this.autofocus = false,
  });

  @override
  State<FocusBorder> createState() => _FocusBorderState();
}

class _FocusBorderState extends State<FocusBorder> {
  bool _isFocused = false;

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: widget.autofocus,
      onFocusChange: (focused) {
        setState(() => _isFocused = focused);
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: _isFocused ? AppColors.tvFocusRing : Colors.transparent,
              width: _isFocused ? 3 : 0,
            ),
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

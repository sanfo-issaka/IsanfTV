import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_theme.dart';

class TvTheme {
  TvTheme._();

  static ThemeData get dark {
    final base = AppTheme.dark;
    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        headlineLarge: base.textTheme.headlineLarge?.copyWith(fontSize: 32),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(fontSize: 28),
        titleLarge: base.textTheme.titleLarge?.copyWith(fontSize: 24),
        titleMedium: base.textTheme.titleMedium?.copyWith(fontSize: 20),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(fontSize: 18),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(fontSize: 16),
        labelLarge: base.textTheme.labelLarge?.copyWith(fontSize: 16),
      ),
    );
  }

  static BoxDecoration focusDecoration({bool focused = false}) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(8),
      border: Border.all(
        color: focused ? AppColors.tvFocusRing : Colors.transparent,
        width: focused ? 3 : 0,
      ),
    );
  }
}

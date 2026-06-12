import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ChannelSearchBar extends StatelessWidget {
  final ValueChanged<String> onChanged;
  final String hintText;

  const ChannelSearchBar({
    super.key,
    required this.onChanged,
    this.hintText = 'Search channels...',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: TextField(
        onChanged: onChanged,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: const Icon(Icons.search, color: AppColors.textTertiary),
          suffixIcon: const Icon(Icons.tune, color: AppColors.textTertiary),
        ),
      ),
    );
  }
}

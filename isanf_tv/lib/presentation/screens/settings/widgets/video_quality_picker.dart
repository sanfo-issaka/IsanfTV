import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../domain/entities/player_settings.dart';

class VideoQualityPicker extends StatelessWidget {
  final VideoQuality current;
  final ValueChanged<VideoQuality> onSelected;

  const VideoQualityPicker({
    super.key,
    required this.current,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Video Quality',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...VideoQuality.values.map((quality) {
            final isSelected = quality == current;
            return ListTile(
              leading: Icon(
                isSelected ? Icons.check_circle : Icons.circle_outlined,
                color: isSelected ? AppColors.primary : AppColors.textTertiary,
              ),
              title: Text(_label(quality)),
              subtitle: Text(_description(quality)),
              selected: isSelected,
              onTap: () {
                onSelected(quality);
                Navigator.pop(context);
              },
            );
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  String _label(VideoQuality quality) {
    switch (quality) {
      case VideoQuality.auto:
        return 'Auto';
      case VideoQuality.p1080:
        return '1080p';
      case VideoQuality.p720:
        return '720p';
      case VideoQuality.p480:
        return '480p';
      case VideoQuality.p360:
        return '360p';
    }
  }

  String _description(VideoQuality quality) {
    switch (quality) {
      case VideoQuality.auto:
        return 'Adjust quality based on connection';
      case VideoQuality.p1080:
        return 'Full HD - Best quality';
      case VideoQuality.p720:
        return 'HD - Good balance';
      case VideoQuality.p480:
        return 'SD - Save data';
      case VideoQuality.p360:
        return 'Low - Minimal data usage';
    }
  }
}

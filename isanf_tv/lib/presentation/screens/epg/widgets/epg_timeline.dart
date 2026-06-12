import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';

class EpgTimeline extends StatelessWidget {
  final DateTime startTime;
  final int hoursToShow;

  const EpgTimeline({
    super.key,
    required this.startTime,
    this.hoursToShow = 24,
  });

  @override
  Widget build(BuildContext context) {
    final timeFormat = DateFormat('HH:mm');

    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: hoursToShow * 2,
        itemBuilder: (context, index) {
          final time = startTime.add(Duration(minutes: index * 30));
          final isNow = DateTime.now().difference(time).abs() <
              const Duration(minutes: 15);

          return Container(
            width: 100,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: isNow ? AppColors.primary : AppColors.dividerDark,
                  width: isNow ? 2 : 1,
                ),
              ),
            ),
            child: Text(
              timeFormat.format(time),
              style: TextStyle(
                color: isNow ? AppColors.primary : AppColors.textTertiary,
                fontSize: 12,
                fontWeight: isNow ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          );
        },
      ),
    );
  }
}

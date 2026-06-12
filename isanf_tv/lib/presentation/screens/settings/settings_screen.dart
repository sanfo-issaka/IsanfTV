import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../domain/entities/player_settings.dart';
import '../../providers/settings_provider.dart';
import 'widgets/parental_pin_dialog.dart';
import 'widgets/video_quality_picker.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playerSettings = ref.watch(playerSettingsProvider);
    final parentalSettings = ref.watch(parentalSettingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          _SectionHeader(title: 'Playback'),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.high_quality),
                  title: const Text('Video Quality'),
                  subtitle: Text(_qualityLabel(playerSettings.preferredQuality)),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (_) => VideoQualityPicker(
                        current: playerSettings.preferredQuality,
                        onSelected: (quality) {
                          ref.read(playerSettingsProvider.notifier).update(
                                playerSettings.copyWith(
                                    preferredQuality: quality),
                              );
                        },
                      ),
                    );
                  },
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.memory),
                  title: const Text('Hardware Decoding'),
                  subtitle: const Text('Use GPU for video playback'),
                  value: playerSettings.hardwareDecoding,
                  onChanged: (value) {
                    ref.read(playerSettingsProvider.notifier).update(
                          playerSettings.copyWith(hardwareDecoding: value),
                        );
                  },
                ),
                SwitchListTile(
                  secondary: const Icon(Icons.subtitles),
                  title: const Text('Show Subtitles'),
                  value: playerSettings.showSubtitles,
                  onChanged: (value) {
                    ref.read(playerSettingsProvider.notifier).update(
                          playerSettings.copyWith(showSubtitles: value),
                        );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionHeader(title: 'Parental Controls'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.lock),
                  title: const Text('Parental Lock'),
                  subtitle: Text(parentalSettings.isEnabled
                      ? 'PIN protection enabled'
                      : 'Disabled'),
                  value: parentalSettings.isEnabled,
                  onChanged: (value) {
                    if (value) {
                      showDialog(
                        context: context,
                        builder: (_) => ParentalPinDialog(
                          onPinSet: (pin) {
                            ref
                                .read(parentalSettingsProvider.notifier)
                                .setPin(pin);
                          },
                        ),
                      );
                    } else {
                      ref
                          .read(parentalSettingsProvider.notifier)
                          .disable();
                    }
                  },
                ),
                if (parentalSettings.isEnabled)
                  ListTile(
                    leading: const Icon(Icons.vpn_key),
                    title: const Text('Change PIN'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (_) => ParentalPinDialog(
                          onPinSet: (pin) {
                            ref
                                .read(parentalSettingsProvider.notifier)
                                .setPin(pin);
                          },
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _SectionHeader(title: 'About'),
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('IsanfTV'),
                  subtitle: Text('Version 1.0.0'),
                ),
                ListTile(
                  leading: const Icon(Icons.gavel),
                  title: const Text('Legal Notice'),
                  subtitle: const Text(
                    'This app does not provide media content. Users must provide their own legal content.',
                  ),
                  isThreeLine: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _qualityLabel(VideoQuality quality) {
    switch (quality) {
      case VideoQuality.auto:
        return 'Auto';
      case VideoQuality.p1080:
        return '1080p HD';
      case VideoQuality.p720:
        return '720p';
      case VideoQuality.p480:
        return '480p';
      case VideoQuality.p360:
        return '360p';
    }
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
    );
  }
}

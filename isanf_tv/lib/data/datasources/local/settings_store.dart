import '../../../domain/entities/player_settings.dart';
import 'hive_database.dart';

class SettingsStore {
  static const String _settingsKey = 'player_settings';

  PlayerSettings get() {
    final map = HiveDatabase.settingsBox.get(_settingsKey);
    if (map == null) return const PlayerSettings();
    return PlayerSettings(
      preferredQuality: VideoQuality.values[map['preferredQuality'] as int? ?? 0],
      bufferDurationMs: map['bufferDurationMs'] as int? ?? 5000,
      hardwareDecoding: map['hardwareDecoding'] as bool? ?? true,
      preferredAudioLang: map['preferredAudioLang'] as String? ?? 'fre',
      preferredSubtitleLang: map['preferredSubtitleLang'] as String? ?? 'fre',
      showSubtitles: map['showSubtitles'] as bool? ?? false,
      playbackSpeed: (map['playbackSpeed'] as num?)?.toDouble() ?? 1.0,
    );
  }

  Future<void> save(PlayerSettings settings) async {
    await HiveDatabase.settingsBox.put(_settingsKey, {
      'preferredQuality': settings.preferredQuality.index,
      'bufferDurationMs': settings.bufferDurationMs,
      'hardwareDecoding': settings.hardwareDecoding,
      'preferredAudioLang': settings.preferredAudioLang,
      'preferredSubtitleLang': settings.preferredSubtitleLang,
      'showSubtitles': settings.showSubtitles,
      'playbackSpeed': settings.playbackSpeed,
    });
  }
}

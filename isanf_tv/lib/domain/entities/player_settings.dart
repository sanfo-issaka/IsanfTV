import 'package:equatable/equatable.dart';

enum VideoQuality { auto, p1080, p720, p480, p360 }

class PlayerSettings extends Equatable {
  final VideoQuality preferredQuality;
  final int bufferDurationMs;
  final bool hardwareDecoding;
  final String preferredAudioLang;
  final String preferredSubtitleLang;
  final bool showSubtitles;
  final double playbackSpeed;

  const PlayerSettings({
    this.preferredQuality = VideoQuality.auto,
    this.bufferDurationMs = 5000,
    this.hardwareDecoding = true,
    this.preferredAudioLang = 'fre',
    this.preferredSubtitleLang = 'fre',
    this.showSubtitles = false,
    this.playbackSpeed = 1.0,
  });

  PlayerSettings copyWith({
    VideoQuality? preferredQuality,
    int? bufferDurationMs,
    bool? hardwareDecoding,
    String? preferredAudioLang,
    String? preferredSubtitleLang,
    bool? showSubtitles,
    double? playbackSpeed,
  }) {
    return PlayerSettings(
      preferredQuality: preferredQuality ?? this.preferredQuality,
      bufferDurationMs: bufferDurationMs ?? this.bufferDurationMs,
      hardwareDecoding: hardwareDecoding ?? this.hardwareDecoding,
      preferredAudioLang: preferredAudioLang ?? this.preferredAudioLang,
      preferredSubtitleLang: preferredSubtitleLang ?? this.preferredSubtitleLang,
      showSubtitles: showSubtitles ?? this.showSubtitles,
      playbackSpeed: playbackSpeed ?? this.playbackSpeed,
    );
  }

  @override
  List<Object?> get props => [
        preferredQuality,
        bufferDurationMs,
        hardwareDecoding,
        preferredAudioLang,
        preferredSubtitleLang,
        showSubtitles,
        playbackSpeed,
      ];
}

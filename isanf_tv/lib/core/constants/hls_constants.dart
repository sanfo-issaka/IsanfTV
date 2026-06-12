class HlsConstants {
  HlsConstants._();

  static const int defaultBufferMs = 5000;
  static const int minBufferMs = 2000;
  static const int maxBufferMs = 30000;

  static const int preBufferChannels = 1;

  static const List<String> supportedCodecs = [
    'h264',
    'h265',
    'hevc',
    'aac',
    'ac3',
    'eac3',
    'mp3',
  ];

  static const Map<String, String> qualityLabels = {
    'auto': 'Auto',
    '1080': '1080p HD',
    '720': '720p',
    '480': '480p',
    '360': '360p',
  };
}

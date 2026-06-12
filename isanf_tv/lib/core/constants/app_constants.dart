class AppConstants {
  AppConstants._();

  static const String appName = 'IsanfTV';
  static const String appVersion = '1.0.0';

  static const Duration httpTimeout = Duration(seconds: 30);
  static const Duration playlistRefreshInterval = Duration(hours: 6);
  static const Duration epgRefreshInterval = Duration(hours: 12);
  static const Duration watchPositionSaveInterval = Duration(seconds: 10);

  static const int maxPlaylists = 20;
  static const int maxRecentChannels = 50;
  static const int activationCodeLength = 6;
  static const int parentalPinLength = 4;

  static const String hivePlaylistsBox = 'playlists';
  static const String hiveChannelsBox = 'channels';
  static const String hiveFavoritesBox = 'favorites';
  static const String hiveSettingsBox = 'settings';
  static const String hiveEpgBox = 'epg';
  static const String hiveWatchHistoryBox = 'watch_history';
  static const String hiveParentalBox = 'parental';
}

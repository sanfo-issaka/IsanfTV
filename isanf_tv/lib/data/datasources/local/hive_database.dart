import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/constants/app_constants.dart';

class HiveDatabase {
  HiveDatabase._();

  static late Box<Map> _playlistsBox;
  static late Box<Map> _channelsBox;
  static late Box<Map> _favoritesBox;
  static late Box<Map> _settingsBox;
  static late Box<Map> _epgBox;
  static late Box<Map> _watchHistoryBox;
  static late Box<Map> _parentalBox;

  static Box<Map> get playlistsBox => _playlistsBox;
  static Box<Map> get channelsBox => _channelsBox;
  static Box<Map> get favoritesBox => _favoritesBox;
  static Box<Map> get settingsBox => _settingsBox;
  static Box<Map> get epgBox => _epgBox;
  static Box<Map> get watchHistoryBox => _watchHistoryBox;
  static Box<Map> get parentalBox => _parentalBox;

  static Future<void> initialize() async {
    _playlistsBox = await Hive.openBox<Map>(AppConstants.hivePlaylistsBox);
    _channelsBox = await Hive.openBox<Map>(AppConstants.hiveChannelsBox);
    _favoritesBox = await Hive.openBox<Map>(AppConstants.hiveFavoritesBox);
    _settingsBox = await Hive.openBox<Map>(AppConstants.hiveSettingsBox);
    _epgBox = await Hive.openBox<Map>(AppConstants.hiveEpgBox);
    _watchHistoryBox = await Hive.openBox<Map>(AppConstants.hiveWatchHistoryBox);
    _parentalBox = await Hive.openBox<Map>(AppConstants.hiveParentalBox);
  }

  static Future<void> clearAll() async {
    await _playlistsBox.clear();
    await _channelsBox.clear();
    await _favoritesBox.clear();
    await _settingsBox.clear();
    await _epgBox.clear();
    await _watchHistoryBox.clear();
    await _parentalBox.clear();
  }
}

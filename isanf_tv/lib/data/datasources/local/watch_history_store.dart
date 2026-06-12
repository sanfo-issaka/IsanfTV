import '../../../domain/entities/watch_position.dart';
import 'hive_database.dart';

class WatchHistoryStore {
  WatchPosition? get(String channelId) {
    final map = HiveDatabase.watchHistoryBox.get(channelId);
    if (map == null) return null;
    return WatchPosition(
      channelId: map['channelId'] as String,
      position: Duration(milliseconds: map['positionMs'] as int),
      timestamp: DateTime.parse(map['timestamp'] as String),
    );
  }

  Future<void> save(WatchPosition position) async {
    await HiveDatabase.watchHistoryBox.put(position.channelId, {
      'channelId': position.channelId,
      'positionMs': position.position.inMilliseconds,
      'timestamp': position.timestamp.toIso8601String(),
    });
  }

  Future<void> delete(String channelId) async {
    await HiveDatabase.watchHistoryBox.delete(channelId);
  }

  Future<void> clear() async {
    await HiveDatabase.watchHistoryBox.clear();
  }
}

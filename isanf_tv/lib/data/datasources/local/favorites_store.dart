import 'hive_database.dart';

class FavoritesStore {
  Set<String> getAll() {
    return HiveDatabase.favoritesBox.keys.cast<String>().toSet();
  }

  bool isFavorite(String channelId) {
    return HiveDatabase.favoritesBox.containsKey(channelId);
  }

  Future<void> add(String channelId) async {
    await HiveDatabase.favoritesBox.put(channelId, {
      'channelId': channelId,
      'addedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> remove(String channelId) async {
    await HiveDatabase.favoritesBox.delete(channelId);
  }

  Future<void> clear() async {
    await HiveDatabase.favoritesBox.clear();
  }
}

import '../../models/playlist_model.dart';
import 'hive_database.dart';

class PlaylistStore {
  List<PlaylistModel> getAll() {
    return HiveDatabase.playlistsBox.values
        .map((map) => PlaylistModel.fromMap(map))
        .toList();
  }

  PlaylistModel? getById(String id) {
    final map = HiveDatabase.playlistsBox.get(id);
    if (map == null) return null;
    return PlaylistModel.fromMap(map);
  }

  Future<void> save(PlaylistModel model) async {
    await HiveDatabase.playlistsBox.put(model.id, model.toMap());
  }

  Future<void> delete(String id) async {
    await HiveDatabase.playlistsBox.delete(id);
  }

  Future<void> deleteAll() async {
    await HiveDatabase.playlistsBox.clear();
  }
}

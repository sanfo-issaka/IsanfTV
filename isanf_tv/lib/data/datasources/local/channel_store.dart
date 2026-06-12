import '../../models/channel_model.dart';
import 'hive_database.dart';

class ChannelStore {
  List<ChannelModel> getAll() {
    return HiveDatabase.channelsBox.values
        .map((map) => ChannelModel.fromMap(map))
        .toList();
  }

  List<ChannelModel> getByPlaylistId(String playlistId) {
    return getAll()
        .where((ch) => ch.playlistId == playlistId)
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  List<ChannelModel> getByGroup(String group) {
    return getAll()
        .where((ch) => ch.group == group)
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  ChannelModel? getById(String id) {
    final map = HiveDatabase.channelsBox.get(id);
    if (map == null) return null;
    return ChannelModel.fromMap(map);
  }

  Future<void> save(ChannelModel model) async {
    await HiveDatabase.channelsBox.put(model.id, model.toMap());
  }

  Future<void> saveAll(List<ChannelModel> models) async {
    final entries = <String, Map<String, dynamic>>{};
    for (final model in models) {
      entries[model.id] = model.toMap();
    }
    await HiveDatabase.channelsBox.putAll(entries);
  }

  Future<void> deleteByPlaylistId(String playlistId) async {
    final keys = HiveDatabase.channelsBox.keys.where((key) {
      final map = HiveDatabase.channelsBox.get(key);
      return map != null && map['playlistId'] == playlistId;
    }).toList();
    await HiveDatabase.channelsBox.deleteAll(keys);
  }

  Future<void> deleteAll() async {
    await HiveDatabase.channelsBox.clear();
  }
}

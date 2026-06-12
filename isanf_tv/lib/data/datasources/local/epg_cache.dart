import '../../models/epg_program_model.dart';
import 'hive_database.dart';

class EpgCache {
  List<EpgProgramModel> getByChannelId(String channelEpgId) {
    final map = HiveDatabase.epgBox.get(channelEpgId);
    if (map == null) return [];
    final programs = (map['programs'] as List?)
        ?.map((p) => EpgProgramModel.fromMap(p as Map))
        .toList();
    return programs ?? [];
  }

  Future<void> savePrograms(
      String channelEpgId, List<EpgProgramModel> programs) async {
    await HiveDatabase.epgBox.put(channelEpgId, {
      'channelEpgId': channelEpgId,
      'programs': programs.map((p) => p.toMap()).toList(),
      'cachedAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> saveAll(Map<String, List<EpgProgramModel>> epgData) async {
    final entries = <String, Map<String, dynamic>>{};
    for (final entry in epgData.entries) {
      entries[entry.key] = {
        'channelEpgId': entry.key,
        'programs': entry.value.map((p) => p.toMap()).toList(),
        'cachedAt': DateTime.now().toIso8601String(),
      };
    }
    await HiveDatabase.epgBox.putAll(entries);
  }

  DateTime? getLastCachedTime(String channelEpgId) {
    final map = HiveDatabase.epgBox.get(channelEpgId);
    if (map == null) return null;
    final cachedAt = map['cachedAt'] as String?;
    return cachedAt != null ? DateTime.tryParse(cachedAt) : null;
  }

  Future<void> clear() async {
    await HiveDatabase.epgBox.clear();
  }
}

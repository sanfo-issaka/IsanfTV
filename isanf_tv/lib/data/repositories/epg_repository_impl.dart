import '../../core/constants/app_constants.dart';
import '../../domain/entities/epg_program.dart';
import '../../domain/repositories/epg_repository.dart';
import '../datasources/local/epg_cache.dart';
import '../datasources/remote/epg_remote_source.dart';
import '../models/epg_program_model.dart';
import '../parsers/xmltv_parser.dart';

class EpgRepositoryImpl implements EpgRepository {
  final EpgCache _cache;
  final EpgRemoteSource _remoteSource;

  EpgRepositoryImpl({
    required EpgCache cache,
    required EpgRemoteSource remoteSource,
  })  : _cache = cache,
        _remoteSource = remoteSource;

  @override
  List<EpgProgram> getByChannelId(String channelEpgId) {
    return _cache
        .getByChannelId(channelEpgId)
        .map((m) => m.toEntity())
        .toList();
  }

  @override
  EpgProgram? getCurrentProgram(String channelEpgId) {
    final programs = getByChannelId(channelEpgId);
    final now = DateTime.now();
    for (final program in programs) {
      if (now.isAfter(program.start) && now.isBefore(program.stop)) {
        return program;
      }
    }
    return null;
  }

  @override
  EpgProgram? getNextProgram(String channelEpgId) {
    final programs = getByChannelId(channelEpgId);
    final now = DateTime.now();
    for (final program in programs) {
      if (program.start.isAfter(now)) {
        return program;
      }
    }
    return null;
  }

  @override
  Future<void> loadFromUrl(String url) async {
    final content = await _remoteSource.fetchEpg(url);
    final parsed = XmltvParser.parse(content);

    final modelMap = <String, List<EpgProgramModel>>{};
    for (final entry in parsed.entries) {
      modelMap[entry.key] =
          entry.value.map((p) => EpgProgramModel.fromEntity(p)).toList();
    }

    await _cache.saveAll(modelMap);
  }

  @override
  bool isCacheValid(String channelEpgId) {
    final lastCached = _cache.getLastCachedTime(channelEpgId);
    if (lastCached == null) return false;
    return DateTime.now().difference(lastCached) <
        AppConstants.epgRefreshInterval;
  }
}

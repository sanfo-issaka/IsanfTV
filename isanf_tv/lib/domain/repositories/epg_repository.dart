import '../entities/epg_program.dart';

abstract class EpgRepository {
  List<EpgProgram> getByChannelId(String channelEpgId);
  EpgProgram? getCurrentProgram(String channelEpgId);
  EpgProgram? getNextProgram(String channelEpgId);
  Future<void> loadFromUrl(String url);
  bool isCacheValid(String channelEpgId);
}

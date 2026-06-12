import '../../domain/entities/channel.dart';
import '../../domain/entities/channel_group.dart';
import '../../domain/repositories/channel_repository.dart';
import '../datasources/local/channel_store.dart';

class ChannelRepositoryImpl implements ChannelRepository {
  final ChannelStore _channelStore;

  ChannelRepositoryImpl({required ChannelStore channelStore})
      : _channelStore = channelStore;

  @override
  List<Channel> getAll() {
    return _channelStore.getAll().map((m) => m.toEntity()).toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  @override
  List<Channel> getByPlaylistId(String playlistId) {
    return _channelStore
        .getByPlaylistId(playlistId)
        .map((m) => m.toEntity())
        .toList();
  }

  @override
  List<Channel> getByGroup(String group) {
    return _channelStore.getByGroup(group).map((m) => m.toEntity()).toList();
  }

  @override
  Channel? getById(String id) {
    return _channelStore.getById(id)?.toEntity();
  }

  @override
  List<ChannelGroup> getGroups() {
    final channels = getAll();
    final groupMap = <String, List<Channel>>{};

    for (final channel in channels) {
      groupMap.putIfAbsent(channel.group, () => []);
      groupMap[channel.group]!.add(channel);
    }

    return groupMap.entries.map((entry) {
      return ChannelGroup(
        name: entry.key,
        channelCount: entry.value.length,
        iconUrl: entry.value.first.logoUrl,
      );
    }).toList()
      ..sort((a, b) => a.name.compareTo(b.name));
  }

  @override
  List<Channel> search(String query) {
    if (query.isEmpty) return [];
    final lowerQuery = query.toLowerCase();
    return getAll()
        .where((ch) =>
            ch.name.toLowerCase().contains(lowerQuery) ||
            ch.group.toLowerCase().contains(lowerQuery))
        .toList();
  }
}

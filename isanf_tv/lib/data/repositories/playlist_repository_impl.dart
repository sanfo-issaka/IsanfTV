import 'package:uuid/uuid.dart';

import '../../domain/entities/playlist.dart';
import '../../domain/repositories/playlist_repository.dart';
import '../datasources/local/channel_store.dart';
import '../datasources/local/playlist_store.dart';
import '../datasources/remote/m3u_remote_source.dart';
import '../models/channel_model.dart';
import '../models/playlist_model.dart';
import '../parsers/m3u_parser.dart';

class PlaylistRepositoryImpl implements PlaylistRepository {
  final PlaylistStore _playlistStore;
  final ChannelStore _channelStore;
  final M3uRemoteSource _remoteSource;
  final _uuid = const Uuid();

  PlaylistRepositoryImpl({
    required PlaylistStore playlistStore,
    required ChannelStore channelStore,
    required M3uRemoteSource remoteSource,
  })  : _playlistStore = playlistStore,
        _channelStore = channelStore,
        _remoteSource = remoteSource;

  @override
  List<Playlist> getAll() {
    return _playlistStore.getAll().map((m) => m.toEntity()).toList();
  }

  @override
  Playlist? getById(String id) {
    return _playlistStore.getById(id)?.toEntity();
  }

  @override
  Future<Playlist> addFromUrl(String name, String url,
      {String? epgUrl}) async {
    final id = _uuid.v4();
    final now = DateTime.now();

    final content = await _remoteSource.fetchPlaylist(url);
    final channels = M3uParser.parse(content, id);

    final channelModels =
        channels.map((ch) => ChannelModel.fromEntity(ch)).toList();
    await _channelStore.saveAll(channelModels);

    final playlist = Playlist(
      id: id,
      name: name,
      url: url,
      epgUrl: epgUrl,
      channelCount: channels.length,
      lastRefreshed: now,
      createdAt: now,
    );

    await _playlistStore.save(PlaylistModel.fromEntity(playlist));
    return playlist;
  }

  @override
  Future<void> refresh(String id) async {
    final existing = _playlistStore.getById(id);
    if (existing == null) return;

    await _channelStore.deleteByPlaylistId(id);

    final content = await _remoteSource.fetchPlaylist(existing.url);
    final channels = M3uParser.parse(content, id);

    final channelModels =
        channels.map((ch) => ChannelModel.fromEntity(ch)).toList();
    await _channelStore.saveAll(channelModels);

    final updated = existing.toEntity().copyWith(
          channelCount: channels.length,
          lastRefreshed: DateTime.now(),
        );
    await _playlistStore.save(PlaylistModel.fromEntity(updated));
  }

  @override
  Future<void> delete(String id) async {
    await _channelStore.deleteByPlaylistId(id);
    await _playlistStore.delete(id);
  }

  @override
  Future<void> update(Playlist playlist) async {
    await _playlistStore.save(PlaylistModel.fromEntity(playlist));
  }
}

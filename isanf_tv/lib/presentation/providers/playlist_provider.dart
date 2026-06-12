import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local/channel_store.dart';
import '../../data/datasources/local/playlist_store.dart';
import '../../data/datasources/remote/m3u_remote_source.dart';
import '../../data/repositories/playlist_repository_impl.dart';
import '../../domain/entities/playlist.dart';
import '../../domain/repositories/playlist_repository.dart';

final playlistRepositoryProvider = Provider<PlaylistRepository>((ref) {
  return PlaylistRepositoryImpl(
    playlistStore: PlaylistStore(),
    channelStore: ChannelStore(),
    remoteSource: M3uRemoteSource(),
  );
});

final playlistListProvider =
    StateNotifierProvider<PlaylistListNotifier, AsyncValue<List<Playlist>>>(
        (ref) {
  return PlaylistListNotifier(ref.watch(playlistRepositoryProvider));
});

class PlaylistListNotifier
    extends StateNotifier<AsyncValue<List<Playlist>>> {
  final PlaylistRepository _repo;

  PlaylistListNotifier(this._repo) : super(const AsyncValue.loading()) {
    load();
  }

  void load() {
    try {
      final playlists = _repo.getAll();
      state = AsyncValue.data(playlists);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> addPlaylist(String name, String url, {String? epgUrl}) async {
    try {
      state = const AsyncValue.loading();
      await _repo.addFromUrl(name, url, epgUrl: epgUrl);
      load();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> refreshPlaylist(String id) async {
    try {
      await _repo.refresh(id);
      load();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> deletePlaylist(String id) async {
    try {
      await _repo.delete(id);
      load();
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

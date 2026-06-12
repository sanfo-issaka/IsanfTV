import '../entities/playlist.dart';

abstract class PlaylistRepository {
  List<Playlist> getAll();
  Playlist? getById(String id);
  Future<Playlist> addFromUrl(String name, String url, {String? epgUrl});
  Future<void> refresh(String id);
  Future<void> delete(String id);
  Future<void> update(Playlist playlist);
}

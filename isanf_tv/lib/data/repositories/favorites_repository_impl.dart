import '../../domain/entities/channel.dart';
import '../../domain/repositories/favorites_repository.dart';
import '../datasources/local/channel_store.dart';
import '../datasources/local/favorites_store.dart';

class FavoritesRepositoryImpl implements FavoritesRepository {
  final FavoritesStore _favoritesStore;
  final ChannelStore _channelStore;

  FavoritesRepositoryImpl({
    required FavoritesStore favoritesStore,
    required ChannelStore channelStore,
  })  : _favoritesStore = favoritesStore,
        _channelStore = channelStore;

  @override
  Set<String> getFavoriteIds() {
    return _favoritesStore.getAll();
  }

  @override
  bool isFavorite(String channelId) {
    return _favoritesStore.isFavorite(channelId);
  }

  @override
  Future<void> toggle(String channelId) async {
    if (_favoritesStore.isFavorite(channelId)) {
      await _favoritesStore.remove(channelId);
    } else {
      await _favoritesStore.add(channelId);
    }
  }

  @override
  List<Channel> getFavoriteChannels() {
    final favoriteIds = _favoritesStore.getAll();
    return favoriteIds
        .map((id) => _channelStore.getById(id)?.toEntity())
        .where((ch) => ch != null)
        .cast<Channel>()
        .toList();
  }
}

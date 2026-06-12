import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local/channel_store.dart';
import '../../data/datasources/local/favorites_store.dart';
import '../../data/repositories/favorites_repository_impl.dart';
import '../../domain/entities/channel.dart';
import '../../domain/repositories/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepositoryImpl(
    favoritesStore: FavoritesStore(),
    channelStore: ChannelStore(),
  );
});

final favoriteIdsProvider =
    StateNotifierProvider<FavoriteIdsNotifier, Set<String>>((ref) {
  return FavoriteIdsNotifier(ref.watch(favoritesRepositoryProvider));
});

final favoriteChannelsProvider = Provider<List<Channel>>((ref) {
  ref.watch(favoriteIdsProvider);
  return ref.watch(favoritesRepositoryProvider).getFavoriteChannels();
});

class FavoriteIdsNotifier extends StateNotifier<Set<String>> {
  final FavoritesRepository _repo;

  FavoriteIdsNotifier(this._repo) : super({}) {
    state = _repo.getFavoriteIds();
  }

  Future<void> toggle(String channelId) async {
    await _repo.toggle(channelId);
    state = _repo.getFavoriteIds();
  }

  bool isFavorite(String channelId) => state.contains(channelId);
}

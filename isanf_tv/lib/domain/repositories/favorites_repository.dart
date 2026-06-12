import '../entities/channel.dart';

abstract class FavoritesRepository {
  Set<String> getFavoriteIds();
  bool isFavorite(String channelId);
  Future<void> toggle(String channelId);
  List<Channel> getFavoriteChannels();
}

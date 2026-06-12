import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/player_provider.dart';
import '../channels/widgets/channel_list_tile.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteChannelsProvider);
    final favoriteIds = ref.watch(favoriteIdsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        actions: [
          if (favorites.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Center(
                child: Text(
                  '${favorites.length} channels',
                  style: const TextStyle(color: AppColors.textTertiary),
                ),
              ),
            ),
        ],
      ),
      body: favorites.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 64,
                    color: AppColors.textTertiary,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No favorites yet',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 18,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tap the heart icon on any channel to add it here',
                    style: TextStyle(color: AppColors.textTertiary),
                  ),
                ],
              ),
            )
          : ListView.separated(
              itemCount: favorites.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, indent: 72),
              itemBuilder: (context, index) {
                final channel = favorites[index];
                return ChannelListTile(
                  channel: channel,
                  isFavorite: favoriteIds.contains(channel.id),
                  onTap: () {
                    ref.read(currentChannelProvider.notifier).state = channel;
                    ref.read(channelListForPlayerProvider.notifier).state =
                        favorites;
                    ref.read(currentChannelIndexProvider.notifier).state =
                        index;
                    context.push('/player');
                  },
                  onFavoriteToggle: () {
                    ref.read(favoriteIdsProvider.notifier).toggle(channel.id);
                  },
                );
              },
            ),
    );
  }
}

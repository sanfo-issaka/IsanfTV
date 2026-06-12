import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../providers/channel_provider.dart';
import '../../providers/favorites_provider.dart';
import '../../providers/player_provider.dart';
import 'widgets/channel_list_tile.dart';

class ChannelListScreen extends ConsumerWidget {
  final String group;

  const ChannelListScreen({super.key, required this.group});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final channels = ref.watch(channelsByGroupProvider(group));

    return Scaffold(
      appBar: AppBar(
        title: Text(group),
        actions: [
          Text(
            '${channels.length} channels',
            style: const TextStyle(color: AppColors.textTertiary),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: channels.isEmpty
          ? const Center(
              child: Text(
                'No channels in this group',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            )
          : ListView.separated(
              itemCount: channels.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, indent: 72),
              itemBuilder: (context, index) {
                final channel = channels[index];
                final isFav =
                    ref.watch(favoriteIdsProvider).contains(channel.id);

                return ChannelListTile(
                  channel: channel,
                  isFavorite: isFav,
                  onTap: () {
                    ref.read(currentChannelProvider.notifier).state = channel;
                    ref.read(channelListForPlayerProvider.notifier).state =
                        channels;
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

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../providers/channel_provider.dart';
import '../../providers/playlist_provider.dart';
import '../../shared/widgets/loading_shimmer.dart';
import 'widgets/channel_group_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlists = ref.watch(playlistListProvider);
    final groups = ref.watch(channelGroupsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'IsanfTV',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearch(context),
          ),
          IconButton(
            icon: const Icon(Icons.playlist_add),
            onPressed: () => context.push('/playlists'),
          ),
        ],
      ),
      body: playlists.when(
        data: (playlistList) {
          if (playlistList.isEmpty) {
            return _EmptyState(
              onAddPlaylist: () => context.push('/playlists'),
            );
          }

          if (groups.isEmpty) {
            return const Center(
              child: Text(
                'No channels found',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.6,
                crossAxisSpacing: AppSpacing.sm,
                mainAxisSpacing: AppSpacing.sm,
              ),
              itemCount: groups.length,
              itemBuilder: (context, index) {
                final group = groups[index];
                return ChannelGroupCard(
                  group: group,
                  onTap: () {
                    context.push('/channels/${Uri.encodeComponent(group.name)}');
                  },
                );
              },
            ),
          );
        },
        loading: () => const LoadingShimmerList(),
        error: (error, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Error: ${error.toString()}',
                style: const TextStyle(color: AppColors.error),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () =>
                    ref.read(playlistListProvider.notifier).load(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSearch(BuildContext context) {
    showSearch(
      context: context,
      delegate: _ChannelSearchDelegate(),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final VoidCallback onAddPlaylist;

  const _EmptyState({required this.onAddPlaylist});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.playlist_add,
              size: 80,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: 24),
            const Text(
              'Welcome to IsanfTV',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add your first M3U playlist to start watching channels.',
              style: TextStyle(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onAddPlaylist,
              icon: const Icon(Icons.add),
              label: const Text('Add Playlist'),
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChannelSearchDelegate extends SearchDelegate {
  @override
  ThemeData appBarTheme(BuildContext context) {
    return Theme.of(context);
  }

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () => query = '',
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildSearch(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildSearch(context);

  Widget _buildSearch(BuildContext context) {
    return Consumer(
      builder: (context, ref, _) {
        if (query.isEmpty) {
          return const Center(
            child: Text(
              'Search channels...',
              style: TextStyle(color: AppColors.textTertiary),
            ),
          );
        }

        final results =
            ref.watch(channelRepositoryProvider).search(query);

        if (results.isEmpty) {
          return const Center(
            child: Text(
              'No channels found',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          );
        }

        return ListView.builder(
          itemCount: results.length,
          itemBuilder: (context, index) {
            final channel = results[index];
            return ListTile(
              leading: const Icon(Icons.live_tv),
              title: Text(channel.name),
              subtitle: Text(channel.group),
              onTap: () {
                close(context, null);
                ref.read(currentChannelProvider.notifier).state = channel;
                context.push('/player');
              },
            );
          },
        );
      },
    );
  }
}

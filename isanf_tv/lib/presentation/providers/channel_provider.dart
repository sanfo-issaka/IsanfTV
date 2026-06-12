import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local/channel_store.dart';
import '../../data/repositories/channel_repository_impl.dart';
import '../../domain/entities/channel.dart';
import '../../domain/entities/channel_group.dart';
import '../../domain/repositories/channel_repository.dart';

final channelRepositoryProvider = Provider<ChannelRepository>((ref) {
  return ChannelRepositoryImpl(channelStore: ChannelStore());
});

final channelGroupsProvider = Provider<List<ChannelGroup>>((ref) {
  ref.watch(channelRefreshProvider);
  return ref.watch(channelRepositoryProvider).getGroups();
});

final channelsByGroupProvider =
    Provider.family<List<Channel>, String>((ref, group) {
  ref.watch(channelRefreshProvider);
  return ref.watch(channelRepositoryProvider).getByGroup(group);
});

final allChannelsProvider = Provider<List<Channel>>((ref) {
  ref.watch(channelRefreshProvider);
  return ref.watch(channelRepositoryProvider).getAll();
});

final channelRefreshProvider = StateProvider<int>((ref) => 0);

void refreshChannels(WidgetRef ref) {
  ref.read(channelRefreshProvider.notifier).state++;
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/channel.dart';
import 'channel_provider.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');

final searchResultsProvider = Provider<List<Channel>>((ref) {
  final query = ref.watch(searchQueryProvider);
  if (query.isEmpty) return [];
  return ref.watch(channelRepositoryProvider).search(query);
});

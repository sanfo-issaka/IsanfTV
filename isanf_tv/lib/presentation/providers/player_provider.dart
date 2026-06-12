import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/channel.dart';
import '../../services/player/media_kit_player_service.dart';
import '../../services/player/player_service.dart';

final playerServiceProvider = Provider<PlayerService>((ref) {
  final service = MediaKitPlayerService();
  ref.onDispose(() => service.dispose());
  return service;
});

final currentChannelProvider = StateProvider<Channel?>((ref) => null);

final playerStateProvider = StreamProvider<PlayerState>((ref) {
  return ref.watch(playerServiceProvider).stateStream;
});

final playerPositionProvider = StreamProvider<Duration>((ref) {
  return ref.watch(playerServiceProvider).positionStream;
});

final playerDurationProvider = StreamProvider<Duration>((ref) {
  return ref.watch(playerServiceProvider).durationStream;
});

final channelListForPlayerProvider = StateProvider<List<Channel>>((ref) => []);
final currentChannelIndexProvider = StateProvider<int>((ref) => 0);

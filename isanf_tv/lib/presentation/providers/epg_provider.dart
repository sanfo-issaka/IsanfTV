import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local/epg_cache.dart';
import '../../data/datasources/remote/epg_remote_source.dart';
import '../../data/repositories/epg_repository_impl.dart';
import '../../domain/entities/epg_program.dart';
import '../../domain/repositories/epg_repository.dart';

final epgRepositoryProvider = Provider<EpgRepository>((ref) {
  return EpgRepositoryImpl(
    cache: EpgCache(),
    remoteSource: EpgRemoteSource(),
  );
});

final epgByChannelProvider =
    Provider.family<List<EpgProgram>, String>((ref, channelEpgId) {
  return ref.watch(epgRepositoryProvider).getByChannelId(channelEpgId);
});

final currentProgramProvider =
    Provider.family<EpgProgram?, String>((ref, channelEpgId) {
  return ref.watch(epgRepositoryProvider).getCurrentProgram(channelEpgId);
});

final epgLoadingProvider =
    StateNotifierProvider<EpgLoadingNotifier, AsyncValue<void>>((ref) {
  return EpgLoadingNotifier(ref.watch(epgRepositoryProvider));
});

class EpgLoadingNotifier extends StateNotifier<AsyncValue<void>> {
  final EpgRepository _repo;

  EpgLoadingNotifier(this._repo) : super(const AsyncValue.data(null));

  Future<void> loadEpg(String url) async {
    state = const AsyncValue.loading();
    try {
      await _repo.loadFromUrl(url);
      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/local/parental_store.dart';
import '../../data/datasources/local/settings_store.dart';
import '../../data/repositories/settings_repository_impl.dart';
import '../../domain/entities/parental_settings.dart';
import '../../domain/entities/player_settings.dart';
import '../../domain/repositories/settings_repository.dart';

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepositoryImpl(
    settingsStore: SettingsStore(),
    parentalStore: ParentalStore(),
  );
});

final playerSettingsProvider =
    StateNotifierProvider<PlayerSettingsNotifier, PlayerSettings>((ref) {
  return PlayerSettingsNotifier(ref.watch(settingsRepositoryProvider));
});

final parentalSettingsProvider =
    StateNotifierProvider<ParentalSettingsNotifier, ParentalSettings>((ref) {
  return ParentalSettingsNotifier(ref.watch(settingsRepositoryProvider));
});

class PlayerSettingsNotifier extends StateNotifier<PlayerSettings> {
  final SettingsRepository _repo;

  PlayerSettingsNotifier(this._repo) : super(const PlayerSettings()) {
    state = _repo.getPlayerSettings();
  }

  Future<void> update(PlayerSettings settings) async {
    await _repo.savePlayerSettings(settings);
    state = settings;
  }
}

class ParentalSettingsNotifier extends StateNotifier<ParentalSettings> {
  final SettingsRepository _repo;

  ParentalSettingsNotifier(this._repo) : super(const ParentalSettings()) {
    state = _repo.getParentalSettings();
  }

  Future<void> setPin(String pin) async {
    final hash = ParentalStore.hashPin(pin);
    final updated = state.copyWith(pinHash: hash, isEnabled: true);
    await _repo.saveParentalSettings(updated);
    state = updated;
  }

  Future<void> toggleChannelLock(String channelId) async {
    final ids = Set<String>.from(state.lockedChannelIds);
    if (ids.contains(channelId)) {
      ids.remove(channelId);
    } else {
      ids.add(channelId);
    }
    final updated = state.copyWith(lockedChannelIds: ids);
    await _repo.saveParentalSettings(updated);
    state = updated;
  }

  Future<void> toggleGroupLock(String group) async {
    final groups = Set<String>.from(state.lockedGroups);
    if (groups.contains(group)) {
      groups.remove(group);
    } else {
      groups.add(group);
    }
    final updated = state.copyWith(lockedGroups: groups);
    await _repo.saveParentalSettings(updated);
    state = updated;
  }

  Future<void> disable() async {
    final updated = state.copyWith(isEnabled: false);
    await _repo.saveParentalSettings(updated);
    state = updated;
  }

  bool verifyPin(String pin) => _repo.verifyPin(pin);
}

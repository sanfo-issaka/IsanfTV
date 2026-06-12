import '../../domain/entities/parental_settings.dart';
import '../../domain/entities/player_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../datasources/local/parental_store.dart';
import '../datasources/local/settings_store.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsStore _settingsStore;
  final ParentalStore _parentalStore;

  SettingsRepositoryImpl({
    required SettingsStore settingsStore,
    required ParentalStore parentalStore,
  })  : _settingsStore = settingsStore,
        _parentalStore = parentalStore;

  @override
  PlayerSettings getPlayerSettings() => _settingsStore.get();

  @override
  Future<void> savePlayerSettings(PlayerSettings settings) =>
      _settingsStore.save(settings);

  @override
  ParentalSettings getParentalSettings() => _parentalStore.get();

  @override
  Future<void> saveParentalSettings(ParentalSettings settings) =>
      _parentalStore.save(settings);

  @override
  bool verifyPin(String pin) => _parentalStore.verifyPin(pin);
}

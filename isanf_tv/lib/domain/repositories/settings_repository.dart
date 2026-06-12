import '../entities/parental_settings.dart';
import '../entities/player_settings.dart';

abstract class SettingsRepository {
  PlayerSettings getPlayerSettings();
  Future<void> savePlayerSettings(PlayerSettings settings);

  ParentalSettings getParentalSettings();
  Future<void> saveParentalSettings(ParentalSettings settings);
  bool verifyPin(String pin);
}

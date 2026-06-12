import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../../../domain/entities/parental_settings.dart';
import 'hive_database.dart';

class ParentalStore {
  static const String _key = 'parental_settings';

  ParentalSettings get() {
    final map = HiveDatabase.parentalBox.get(_key);
    if (map == null) return const ParentalSettings();
    return ParentalSettings(
      pinHash: map['pinHash'] as String?,
      lockedChannelIds:
          Set<String>.from((map['lockedChannelIds'] as List?) ?? []),
      lockedGroups: Set<String>.from((map['lockedGroups'] as List?) ?? []),
      isEnabled: map['isEnabled'] as bool? ?? false,
    );
  }

  Future<void> save(ParentalSettings settings) async {
    await HiveDatabase.parentalBox.put(_key, {
      'pinHash': settings.pinHash,
      'lockedChannelIds': settings.lockedChannelIds.toList(),
      'lockedGroups': settings.lockedGroups.toList(),
      'isEnabled': settings.isEnabled,
    });
  }

  static String hashPin(String pin) {
    return sha256.convert(utf8.encode(pin)).toString();
  }

  bool verifyPin(String pin) {
    final settings = get();
    if (settings.pinHash == null) return false;
    return hashPin(pin) == settings.pinHash;
  }
}

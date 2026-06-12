import 'package:equatable/equatable.dart';

class ParentalSettings extends Equatable {
  final String? pinHash;
  final Set<String> lockedChannelIds;
  final Set<String> lockedGroups;
  final bool isEnabled;

  const ParentalSettings({
    this.pinHash,
    this.lockedChannelIds = const {},
    this.lockedGroups = const {},
    this.isEnabled = false,
  });

  ParentalSettings copyWith({
    String? pinHash,
    Set<String>? lockedChannelIds,
    Set<String>? lockedGroups,
    bool? isEnabled,
  }) {
    return ParentalSettings(
      pinHash: pinHash ?? this.pinHash,
      lockedChannelIds: lockedChannelIds ?? this.lockedChannelIds,
      lockedGroups: lockedGroups ?? this.lockedGroups,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }

  @override
  List<Object?> get props => [pinHash, lockedChannelIds, lockedGroups, isEnabled];
}

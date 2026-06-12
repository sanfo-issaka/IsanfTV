import 'package:equatable/equatable.dart';

class WatchPosition extends Equatable {
  final String channelId;
  final Duration position;
  final DateTime timestamp;

  const WatchPosition({
    required this.channelId,
    required this.position,
    required this.timestamp,
  });

  @override
  List<Object?> get props => [channelId, position, timestamp];
}

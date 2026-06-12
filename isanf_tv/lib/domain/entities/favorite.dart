import 'package:equatable/equatable.dart';

class Favorite extends Equatable {
  final String channelId;
  final DateTime addedAt;
  final int sortOrder;

  const Favorite({
    required this.channelId,
    required this.addedAt,
    this.sortOrder = 0,
  });

  @override
  List<Object?> get props => [channelId, addedAt, sortOrder];
}

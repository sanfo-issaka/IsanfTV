import 'package:equatable/equatable.dart';

class EpgProgram extends Equatable {
  final String channelEpgId;
  final String title;
  final String? description;
  final DateTime start;
  final DateTime stop;
  final String? category;
  final String? icon;
  final String? lang;

  const EpgProgram({
    required this.channelEpgId,
    required this.title,
    this.description,
    required this.start,
    required this.stop,
    this.category,
    this.icon,
    this.lang,
  });

  bool get isLive {
    final now = DateTime.now();
    return now.isAfter(start) && now.isBefore(stop);
  }

  bool get isPast => DateTime.now().isAfter(stop);

  double get progress {
    final now = DateTime.now();
    if (now.isBefore(start)) return 0.0;
    if (now.isAfter(stop)) return 1.0;
    final total = stop.difference(start).inSeconds;
    final elapsed = now.difference(start).inSeconds;
    return total > 0 ? elapsed / total : 0.0;
  }

  @override
  List<Object?> get props => [channelEpgId, title, start, stop];
}

import 'package:equatable/equatable.dart';

class ChannelGroup extends Equatable {
  final String name;
  final int channelCount;
  final String? iconUrl;

  const ChannelGroup({
    required this.name,
    required this.channelCount,
    this.iconUrl,
  });

  @override
  List<Object?> get props => [name, channelCount, iconUrl];
}

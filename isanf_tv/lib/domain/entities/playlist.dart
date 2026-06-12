import 'package:equatable/equatable.dart';

class Playlist extends Equatable {
  final String id;
  final String name;
  final String url;
  final String? filePath;
  final String? epgUrl;
  final int channelCount;
  final DateTime lastRefreshed;
  final DateTime createdAt;
  final bool isActive;

  const Playlist({
    required this.id,
    required this.name,
    required this.url,
    this.filePath,
    this.epgUrl,
    this.channelCount = 0,
    required this.lastRefreshed,
    required this.createdAt,
    this.isActive = true,
  });

  Playlist copyWith({
    String? name,
    String? url,
    String? filePath,
    String? epgUrl,
    int? channelCount,
    DateTime? lastRefreshed,
    bool? isActive,
  }) {
    return Playlist(
      id: id,
      name: name ?? this.name,
      url: url ?? this.url,
      filePath: filePath ?? this.filePath,
      epgUrl: epgUrl ?? this.epgUrl,
      channelCount: channelCount ?? this.channelCount,
      lastRefreshed: lastRefreshed ?? this.lastRefreshed,
      createdAt: createdAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [id, name, url, filePath, epgUrl, channelCount, lastRefreshed, createdAt, isActive];
}

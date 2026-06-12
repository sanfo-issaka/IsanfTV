import 'package:hive/hive.dart';

import '../../domain/entities/playlist.dart';

class PlaylistModel {
  final String id;
  final String name;
  final String url;
  final String? filePath;
  final String? epgUrl;
  final int channelCount;
  final DateTime lastRefreshed;
  final DateTime createdAt;
  final bool isActive;

  PlaylistModel({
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

  Playlist toEntity() {
    return Playlist(
      id: id,
      name: name,
      url: url,
      filePath: filePath,
      epgUrl: epgUrl,
      channelCount: channelCount,
      lastRefreshed: lastRefreshed,
      createdAt: createdAt,
      isActive: isActive,
    );
  }

  factory PlaylistModel.fromEntity(Playlist entity) {
    return PlaylistModel(
      id: entity.id,
      name: entity.name,
      url: entity.url,
      filePath: entity.filePath,
      epgUrl: entity.epgUrl,
      channelCount: entity.channelCount,
      lastRefreshed: entity.lastRefreshed,
      createdAt: entity.createdAt,
      isActive: entity.isActive,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'url': url,
      'filePath': filePath,
      'epgUrl': epgUrl,
      'channelCount': channelCount,
      'lastRefreshed': lastRefreshed.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'isActive': isActive,
    };
  }

  factory PlaylistModel.fromMap(Map<dynamic, dynamic> map) {
    return PlaylistModel(
      id: map['id'] as String,
      name: map['name'] as String,
      url: map['url'] as String,
      filePath: map['filePath'] as String?,
      epgUrl: map['epgUrl'] as String?,
      channelCount: map['channelCount'] as int? ?? 0,
      lastRefreshed: DateTime.parse(map['lastRefreshed'] as String),
      createdAt: DateTime.parse(map['createdAt'] as String),
      isActive: map['isActive'] as bool? ?? true,
    );
  }
}

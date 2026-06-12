import '../../domain/entities/channel.dart';

class ChannelModel {
  final String id;
  final String playlistId;
  final String name;
  final String? logoUrl;
  final String streamUrl;
  final String group;
  final String? epgId;
  final String? language;
  final int sortOrder;
  final bool isNsfw;
  final String? catchupSource;
  final int? catchupDays;
  final Map<String, String>? httpHeaders;

  ChannelModel({
    required this.id,
    required this.playlistId,
    required this.name,
    this.logoUrl,
    required this.streamUrl,
    this.group = 'Uncategorized',
    this.epgId,
    this.language,
    this.sortOrder = 0,
    this.isNsfw = false,
    this.catchupSource,
    this.catchupDays,
    this.httpHeaders,
  });

  Channel toEntity() {
    return Channel(
      id: id,
      playlistId: playlistId,
      name: name,
      logoUrl: logoUrl,
      streamUrl: streamUrl,
      group: group,
      epgId: epgId,
      language: language,
      sortOrder: sortOrder,
      isNsfw: isNsfw,
      catchupSource: catchupSource,
      catchupDays: catchupDays,
      httpHeaders: httpHeaders,
    );
  }

  factory ChannelModel.fromEntity(Channel entity) {
    return ChannelModel(
      id: entity.id,
      playlistId: entity.playlistId,
      name: entity.name,
      logoUrl: entity.logoUrl,
      streamUrl: entity.streamUrl,
      group: entity.group,
      epgId: entity.epgId,
      language: entity.language,
      sortOrder: entity.sortOrder,
      isNsfw: entity.isNsfw,
      catchupSource: entity.catchupSource,
      catchupDays: entity.catchupDays,
      httpHeaders: entity.httpHeaders,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'playlistId': playlistId,
      'name': name,
      'logoUrl': logoUrl,
      'streamUrl': streamUrl,
      'group': group,
      'epgId': epgId,
      'language': language,
      'sortOrder': sortOrder,
      'isNsfw': isNsfw,
      'catchupSource': catchupSource,
      'catchupDays': catchupDays,
      'httpHeaders': httpHeaders,
    };
  }

  factory ChannelModel.fromMap(Map<dynamic, dynamic> map) {
    return ChannelModel(
      id: map['id'] as String,
      playlistId: map['playlistId'] as String,
      name: map['name'] as String,
      logoUrl: map['logoUrl'] as String?,
      streamUrl: map['streamUrl'] as String,
      group: map['group'] as String? ?? 'Uncategorized',
      epgId: map['epgId'] as String?,
      language: map['language'] as String?,
      sortOrder: map['sortOrder'] as int? ?? 0,
      isNsfw: map['isNsfw'] as bool? ?? false,
      catchupSource: map['catchupSource'] as String?,
      catchupDays: map['catchupDays'] as int?,
      httpHeaders: map['httpHeaders'] != null
          ? Map<String, String>.from(map['httpHeaders'] as Map)
          : null,
    );
  }
}

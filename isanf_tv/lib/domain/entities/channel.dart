import 'package:equatable/equatable.dart';

class Channel extends Equatable {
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

  const Channel({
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

  Channel copyWith({
    String? name,
    String? logoUrl,
    String? streamUrl,
    String? group,
    String? epgId,
    String? language,
    int? sortOrder,
    bool? isNsfw,
    String? catchupSource,
    int? catchupDays,
    Map<String, String>? httpHeaders,
  }) {
    return Channel(
      id: id,
      playlistId: playlistId,
      name: name ?? this.name,
      logoUrl: logoUrl ?? this.logoUrl,
      streamUrl: streamUrl ?? this.streamUrl,
      group: group ?? this.group,
      epgId: epgId ?? this.epgId,
      language: language ?? this.language,
      sortOrder: sortOrder ?? this.sortOrder,
      isNsfw: isNsfw ?? this.isNsfw,
      catchupSource: catchupSource ?? this.catchupSource,
      catchupDays: catchupDays ?? this.catchupDays,
      httpHeaders: httpHeaders ?? this.httpHeaders,
    );
  }

  @override
  List<Object?> get props => [id, playlistId, name, streamUrl, group, epgId, sortOrder];
}

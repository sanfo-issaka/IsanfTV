import '../../domain/entities/epg_program.dart';

class EpgProgramModel {
  final String channelEpgId;
  final String title;
  final String? description;
  final DateTime start;
  final DateTime stop;
  final String? category;
  final String? icon;
  final String? lang;

  EpgProgramModel({
    required this.channelEpgId,
    required this.title,
    this.description,
    required this.start,
    required this.stop,
    this.category,
    this.icon,
    this.lang,
  });

  EpgProgram toEntity() {
    return EpgProgram(
      channelEpgId: channelEpgId,
      title: title,
      description: description,
      start: start,
      stop: stop,
      category: category,
      icon: icon,
      lang: lang,
    );
  }

  factory EpgProgramModel.fromEntity(EpgProgram entity) {
    return EpgProgramModel(
      channelEpgId: entity.channelEpgId,
      title: entity.title,
      description: entity.description,
      start: entity.start,
      stop: entity.stop,
      category: entity.category,
      icon: entity.icon,
      lang: entity.lang,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'channelEpgId': channelEpgId,
      'title': title,
      'description': description,
      'start': start.toIso8601String(),
      'stop': stop.toIso8601String(),
      'category': category,
      'icon': icon,
      'lang': lang,
    };
  }

  factory EpgProgramModel.fromMap(Map<dynamic, dynamic> map) {
    return EpgProgramModel(
      channelEpgId: map['channelEpgId'] as String,
      title: map['title'] as String,
      description: map['description'] as String?,
      start: DateTime.parse(map['start'] as String),
      stop: DateTime.parse(map['stop'] as String),
      category: map['category'] as String?,
      icon: map['icon'] as String?,
      lang: map['lang'] as String?,
    );
  }
}

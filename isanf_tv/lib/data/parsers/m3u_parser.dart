import 'package:crypto/crypto.dart';
import 'dart:convert';

import '../../domain/entities/channel.dart';

class M3uParser {
  static List<Channel> parse(String content, String playlistId) {
    final lines = content.split('\n').map((l) => l.trim()).toList();
    if (lines.isEmpty) return [];

    final channels = <Channel>[];
    int sortOrder = 0;

    String? currentName;
    String? currentLogoUrl;
    String? currentGroup;
    String? currentEpgId;
    String? currentLanguage;
    String? catchupSource;
    int? catchupDays;
    final httpHeaders = <String, String>{};

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];

      if (line.isEmpty || line == '#EXTM3U') continue;

      if (line.startsWith('#EXTINF:')) {
        final attrs = _parseExtInf(line);
        currentName = attrs['name'];
        currentLogoUrl = attrs['tvg-logo'];
        currentGroup = attrs['group-title'];
        currentEpgId = attrs['tvg-id'];
        currentLanguage = attrs['tvg-language'];
        catchupSource = attrs['catchup-source'];
        final catchupDaysStr = attrs['catchup-days'];
        catchupDays = catchupDaysStr != null ? int.tryParse(catchupDaysStr) : null;
        continue;
      }

      if (line.startsWith('#EXTVLCOPT:')) {
        final opt = line.substring('#EXTVLCOPT:'.length);
        final eqIndex = opt.indexOf('=');
        if (eqIndex > 0) {
          final key = opt.substring(0, eqIndex).trim();
          final value = opt.substring(eqIndex + 1).trim();
          if (key == 'http-user-agent') {
            httpHeaders['User-Agent'] = value;
          } else if (key == 'http-referrer') {
            httpHeaders['Referer'] = value;
          }
        }
        continue;
      }

      if (line.startsWith('#')) continue;

      if (line.isNotEmpty && !line.startsWith('#')) {
        final streamUrl = line;
        final name = currentName ?? 'Channel ${sortOrder + 1}';
        final id = _generateId(playlistId, streamUrl);

        channels.add(Channel(
          id: id,
          playlistId: playlistId,
          name: name,
          logoUrl: currentLogoUrl,
          streamUrl: streamUrl,
          group: currentGroup ?? 'Uncategorized',
          epgId: currentEpgId,
          language: currentLanguage,
          sortOrder: sortOrder,
          catchupSource: catchupSource,
          catchupDays: catchupDays,
          httpHeaders: httpHeaders.isNotEmpty ? Map.from(httpHeaders) : null,
        ));

        sortOrder++;
        currentName = null;
        currentLogoUrl = null;
        currentGroup = null;
        currentEpgId = null;
        currentLanguage = null;
        catchupSource = null;
        catchupDays = null;
        httpHeaders.clear();
      }
    }

    return channels;
  }

  static Map<String, String> _parseExtInf(String line) {
    final attrs = <String, String>{};

    final commaIndex = line.lastIndexOf(',');
    if (commaIndex > 0) {
      attrs['name'] = line.substring(commaIndex + 1).trim();
    }

    final attrSection = commaIndex > 0
        ? line.substring('#EXTINF:'.length, commaIndex)
        : line.substring('#EXTINF:'.length);

    final regex = RegExp(r'([\w-]+)="([^"]*)"');
    for (final match in regex.allMatches(attrSection)) {
      attrs[match.group(1)!] = match.group(2)!;
    }

    return attrs;
  }

  static String _generateId(String playlistId, String streamUrl) {
    final input = '$playlistId:$streamUrl';
    return md5.convert(utf8.encode(input)).toString();
  }
}

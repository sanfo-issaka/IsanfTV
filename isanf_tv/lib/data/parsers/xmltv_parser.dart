import 'package:xml/xml.dart';

import '../../domain/entities/epg_program.dart';

class XmltvParser {
  static Map<String, List<EpgProgram>> parse(String xmlContent) {
    final programs = <String, List<EpgProgram>>{};

    try {
      final document = XmlDocument.parse(xmlContent);
      final programElements = document.findAllElements('programme');

      for (final element in programElements) {
        final channelId = element.getAttribute('channel');
        final startStr = element.getAttribute('start');
        final stopStr = element.getAttribute('stop');

        if (channelId == null || startStr == null || stopStr == null) continue;

        final start = _parseXmltvDate(startStr);
        final stop = _parseXmltvDate(stopStr);
        if (start == null || stop == null) continue;

        final titleElement = element.findElements('title').firstOrNull;
        final descElement = element.findElements('desc').firstOrNull;
        final categoryElement = element.findElements('category').firstOrNull;
        final iconElement = element.findElements('icon').firstOrNull;

        final program = EpgProgram(
          channelEpgId: channelId,
          title: titleElement?.innerText ?? 'Unknown',
          description: descElement?.innerText,
          start: start,
          stop: stop,
          category: categoryElement?.innerText,
          icon: iconElement?.getAttribute('src'),
          lang: titleElement?.getAttribute('lang'),
        );

        programs.putIfAbsent(channelId, () => []);
        programs[channelId]!.add(program);
      }

      for (final list in programs.values) {
        list.sort((a, b) => a.start.compareTo(b.start));
      }
    } catch (_) {
      // Return empty on parse errors
    }

    return programs;
  }

  static DateTime? _parseXmltvDate(String dateStr) {
    // XMLTV format: 20240101120000 +0000
    try {
      final cleaned = dateStr.replaceAll(' ', '');
      String datePart;
      String offsetPart = '+0000';

      final plusIndex = cleaned.indexOf('+', 1);
      final minusIndex = cleaned.indexOf('-', 1);
      final offsetIndex = plusIndex > 0
          ? plusIndex
          : (minusIndex > 0 ? minusIndex : -1);

      if (offsetIndex > 0) {
        datePart = cleaned.substring(0, offsetIndex);
        offsetPart = cleaned.substring(offsetIndex);
      } else {
        datePart = cleaned;
      }

      while (datePart.length < 14) {
        datePart += '0';
      }

      final year = int.parse(datePart.substring(0, 4));
      final month = int.parse(datePart.substring(4, 6));
      final day = int.parse(datePart.substring(6, 8));
      final hour = int.parse(datePart.substring(8, 10));
      final minute = int.parse(datePart.substring(10, 12));
      final second = int.parse(datePart.substring(12, 14));

      final offsetSign = offsetPart.startsWith('-') ? -1 : 1;
      final offsetClean = offsetPart.replaceAll(RegExp(r'[+-]'), '');
      final offsetHours =
          offsetClean.length >= 2 ? int.parse(offsetClean.substring(0, 2)) : 0;
      final offsetMinutes =
          offsetClean.length >= 4 ? int.parse(offsetClean.substring(2, 4)) : 0;

      final utcDate = DateTime.utc(year, month, day, hour, minute, second);
      final offset = Duration(
        hours: offsetSign * offsetHours,
        minutes: offsetSign * offsetMinutes,
      );

      return utcDate.subtract(offset);
    } catch (_) {
      return null;
    }
  }
}

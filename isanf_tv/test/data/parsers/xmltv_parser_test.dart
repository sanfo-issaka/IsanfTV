import 'package:flutter_test/flutter_test.dart';
import 'package:isanf_tv/data/parsers/xmltv_parser.dart';

void main() {
  group('XmltvParser', () {
    test('parses basic XMLTV', () {
      const xml = '''<?xml version="1.0" encoding="UTF-8"?>
<tv>
  <channel id="CNN.us">
    <display-name>CNN</display-name>
  </channel>
  <programme start="20240101120000 +0000" stop="20240101130000 +0000" channel="CNN.us">
    <title lang="en">News Hour</title>
    <desc>Breaking news coverage</desc>
    <category>News</category>
  </programme>
  <programme start="20240101130000 +0000" stop="20240101140000 +0000" channel="CNN.us">
    <title lang="en">World Report</title>
  </programme>
</tv>''';

      final result = XmltvParser.parse(xml);

      expect(result.containsKey('CNN.us'), true);
      expect(result['CNN.us']!.length, 2);

      final program = result['CNN.us']![0];
      expect(program.title, 'News Hour');
      expect(program.description, 'Breaking news coverage');
      expect(program.category, 'News');
      expect(program.lang, 'en');
      expect(program.channelEpgId, 'CNN.us');
    });

    test('sorts programs by start time', () {
      const xml = '''<?xml version="1.0" encoding="UTF-8"?>
<tv>
  <programme start="20240101140000 +0000" stop="20240101150000 +0000" channel="ch1">
    <title>Later</title>
  </programme>
  <programme start="20240101120000 +0000" stop="20240101130000 +0000" channel="ch1">
    <title>Earlier</title>
  </programme>
</tv>''';

      final result = XmltvParser.parse(xml);
      expect(result['ch1']![0].title, 'Earlier');
      expect(result['ch1']![1].title, 'Later');
    });

    test('handles timezone offsets', () {
      const xml = '''<?xml version="1.0" encoding="UTF-8"?>
<tv>
  <programme start="20240101120000 +0200" stop="20240101130000 +0200" channel="ch1">
    <title>Program</title>
  </programme>
</tv>''';

      final result = XmltvParser.parse(xml);
      final program = result['ch1']![0];
      expect(program.start.hour, 10); // 12:00 +0200 = 10:00 UTC
    });

    test('returns empty map for invalid XML', () {
      final result = XmltvParser.parse('not xml');
      expect(result, isEmpty);
    });

    test('skips programs with missing attributes', () {
      const xml = '''<?xml version="1.0" encoding="UTF-8"?>
<tv>
  <programme channel="ch1">
    <title>No times</title>
  </programme>
  <programme start="20240101120000 +0000" stop="20240101130000 +0000" channel="ch1">
    <title>Valid</title>
  </programme>
</tv>''';

      final result = XmltvParser.parse(xml);
      expect(result['ch1']!.length, 1);
      expect(result['ch1']![0].title, 'Valid');
    });
  });
}

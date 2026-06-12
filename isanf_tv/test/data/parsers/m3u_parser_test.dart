import 'package:flutter_test/flutter_test.dart';
import 'package:isanf_tv/data/parsers/m3u_parser.dart';

void main() {
  group('M3uParser', () {
    test('parses basic M3U playlist', () {
      const content = '''#EXTM3U
#EXTINF:-1 tvg-id="CNN.us" tvg-name="CNN" tvg-logo="https://logo.com/cnn.png" group-title="News",CNN International
http://stream.example.com/cnn/index.m3u8
#EXTINF:-1 tvg-id="BBC.uk" tvg-name="BBC One" tvg-logo="https://logo.com/bbc.png" group-title="News",BBC One
http://stream.example.com/bbc/index.m3u8
#EXTINF:-1 tvg-name="Sport 1" group-title="Sports",Sport 1
http://stream.example.com/sport1/index.m3u8''';

      final channels = M3uParser.parse(content, 'test-playlist');

      expect(channels.length, 3);

      expect(channels[0].name, 'CNN International');
      expect(channels[0].epgId, 'CNN.us');
      expect(channels[0].logoUrl, 'https://logo.com/cnn.png');
      expect(channels[0].group, 'News');
      expect(channels[0].streamUrl, 'http://stream.example.com/cnn/index.m3u8');
      expect(channels[0].sortOrder, 0);

      expect(channels[1].name, 'BBC One');
      expect(channels[1].epgId, 'BBC.uk');
      expect(channels[1].sortOrder, 1);

      expect(channels[2].name, 'Sport 1');
      expect(channels[2].group, 'Sports');
      expect(channels[2].sortOrder, 2);
    });

    test('handles channels without group', () {
      const content = '''#EXTM3U
#EXTINF:-1,My Channel
http://stream.example.com/ch1.m3u8''';

      final channels = M3uParser.parse(content, 'test');

      expect(channels.length, 1);
      expect(channels[0].name, 'My Channel');
      expect(channels[0].group, 'Uncategorized');
    });

    test('parses EXTVLCOPT headers', () {
      const content = '''#EXTM3U
#EXTINF:-1,Protected Channel
#EXTVLCOPT:http-user-agent=MyAgent/1.0
#EXTVLCOPT:http-referrer=https://example.com
http://stream.example.com/protected.m3u8''';

      final channels = M3uParser.parse(content, 'test');

      expect(channels.length, 1);
      expect(channels[0].httpHeaders, isNotNull);
      expect(channels[0].httpHeaders!['User-Agent'], 'MyAgent/1.0');
      expect(channels[0].httpHeaders!['Referer'], 'https://example.com');
    });

    test('parses catchup attributes', () {
      const content = '''#EXTM3U
#EXTINF:-1 catchup-source="http://example.com/catchup?start=\${start}" catchup-days="7",Catchup Channel
http://stream.example.com/live.m3u8''';

      final channels = M3uParser.parse(content, 'test');

      expect(channels.length, 1);
      expect(channels[0].catchupDays, 7);
    });

    test('returns empty list for empty content', () {
      final channels = M3uParser.parse('', 'test');
      expect(channels, isEmpty);
    });

    test('generates unique IDs per playlist+url combination', () {
      const content = '''#EXTM3U
#EXTINF:-1,Channel 1
http://stream1.m3u8''';

      final channels1 = M3uParser.parse(content, 'playlist-1');
      final channels2 = M3uParser.parse(content, 'playlist-2');

      expect(channels1[0].id, isNot(channels2[0].id));
    });
  });
}

import 'package:estrella_music/music_provider/library_pages.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('keeps version across pages and collections', () async {
    var calls = 0;
    final snapshot = await readLibraryPages((query) async {
      if (calls++ > 0) expect(query['version'], 3);
      final offset = query['offset'] as int;
      return {
        'data': {
          'version': 3,
          'hasMore': offset == 0,
          'nextOffset': offset + 1,
          query['collection'] as String: [offset],
        }
      };
    });
    expect(snapshot['server_version'], 3);
    expect(snapshot['albums'], [0, 1]);
    expect(calls, 10);
  });

  test('rejects a stalled cursor before another request', () async {
    await expectLater(
        readLibraryPages((_) async => {
              'data': {
                'version': 3,
                'hasMore': true,
                'nextOffset': 0,
                'favorites': []
              }
            }),
        throwsFormatException);
  });

  test('rejects version drift', () async {
    var version = 0;
    await expectLater(
        readLibraryPages((_) async => {
              'data': {
                'version': ++version,
                'hasMore': true,
                'nextOffset': 1,
                'favorites': [1]
              }
            }),
        throwsStateError);
  });
}

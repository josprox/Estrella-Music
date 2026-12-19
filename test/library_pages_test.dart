import 'package:dio/dio.dart';
import 'package:estrella_music/music_provider/library_pages.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test(
      'first sync uses 40 calls for a large library and resumes a throttled page',
      () async {
    const counts = {
      'favorites': 1061,
      'recent_plays': 219,
      'albums': 3982,
      'artists': 57,
      'playlists': 32
    };
    final waits = <Duration>[];
    final calls = <String>[];
    final result = await readLibraryPages((query) async {
      final key = query['collection'] as String;
      final offset = query['offset'] as int;
      final limit = query['limit'] as int;
      final total = counts[key]!;
      final end = (offset + limit).clamp(0, total);
      final response = await requestLibraryPage(() async {
        calls.add('$key/$offset');
        final options = RequestOptions(path: '/api/sync/pull');
        if (key == 'playlists' && offset == 18 && waits.isEmpty) {
          return Response<dynamic>(
            requestOptions: options,
            statusCode: 429,
            headers: Headers.fromMap({
              'retry-after': ['60']
            }),
          );
        }
        return Response<dynamic>(
            requestOptions: options,
            statusCode: 200,
            data: {
              'data': {
                'version': 634,
                'hasMore': end < total,
                'nextOffset': end,
                key: List.generate(end - offset, (i) => i + offset),
              }
            });
      }, wait: (duration) async {
        waits.add(duration);
      });
      return response.data as Map<String, dynamic>;
    });
    expect(waits, [const Duration(seconds: 60)]);
    expect(calls.length, 41);
    expect(calls.where((x) => x == 'playlists/18'), hasLength(2));
    expect(calls.where((x) => x == 'favorites/0'), hasLength(1));
    for (final entry in counts.entries) {
      expect(result[entry.key], List.generate(entry.value, (i) => i));
    }
  });

  test('does not retry authentication or version errors', () async {
    for (final status in [401, 403, 409]) {
      final response = await requestLibraryPage(
          () async => Response<dynamic>(
                requestOptions: RequestOptions(path: '/api/sync/pull'),
                statusCode: status,
              ),
          wait: (_) async => fail('Unexpected retry'));
      expect(response.statusCode, status);
    }
  });

  test('stops after two retries on repeated timeouts', () async {
    var calls = 0;
    await expectLater(
        requestLibraryPage(() async {
          calls++;
          throw DioException(
              requestOptions: RequestOptions(path: '/api/sync/pull'),
              type: DioExceptionType.receiveTimeout);
        }, wait: (_) async {}),
        throwsA(isA<DioException>()));
    expect(calls, 3);
  });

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

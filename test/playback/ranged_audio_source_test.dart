import 'dart:io';
import 'dart:typed_data';

import 'package:estrella_music/services/music/ranged_audio_source.dart';
import 'package:estrella_music/models/hm_streaming_data.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late HttpServer server;
  late Directory dir;
  late RangedAudioSource source;
  final audio = Uint8List.fromList(
    List.generate(RangedAudioSource.blockSize + 32, (i) => i % 251),
  );
  final requests = <String>[];
  var mode = 'range';

  setUp(() async {
    mode = 'range';
    requests.clear();
    dir = await Directory.systemTemp.createTemp('audio-test-');
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((req) async {
      final range = req.headers.value('range') ?? '';
      requests.add(range);
      final match = RegExp(r'^bytes=(\d+)-(\d+)$').firstMatch(range);
      final res = req.response;
      if (match == null ||
          req.headers.value('user-agent') != 'test' ||
          (mode == 'expire' && requests.length == 2)) {
        res.statusCode = 403;
      } else if (mode == 'full') {
        res.contentLength = audio.length;
        res.add(audio);
      } else {
        final first = int.parse(match[1]!);
        final last = int.parse(match[2]!);
        res.statusCode = 206;
        res.headers.set('content-range', 'bytes $first-$last/${audio.length}');
        res.add(audio.sublist(first, mode == 'short' ? last : last + 1));
      }
      await res.close();
    });
    source = RangedAudioSource(
      uri: Uri.parse('http://127.0.0.1:${server.port}/audio'),
      length: audio.length,
      headers: {'User-Agent': 'test'},
      renew: () async => Audio(
        itag: 251,
        audioCodec: Codec.opus,
        bitrate: 160000,
        url: 'http://127.0.0.1:${server.port}/renewed',
        headers: const {'User-Agent': 'test'},
        size: audio.length,
        mimeType: 'audio/webm; codecs="opus"',
      ),
      mimeType: 'audio/webm; codecs="opus"',
      cacheFile: File('${dir.path}/track'),
    );
  });

  tearDown(() async {
    await server.close(force: true);
    await dir.delete(recursive: true);
  });

  test('bounded reads preserve headers, order and complete cache', () async {
    final response = await source.request();
    expect(response.contentType, 'audio/webm');
    final data = await response.stream.expand((b) => b).toList();
    expect(requests, ['bytes=0-524287', 'bytes=524288-524319']);
    expect(data, audio);
    expect(await source.cacheFile!.readAsBytes(), audio);
  });

  test('seeks use an exclusive end and never publish a partial cache',
      () async {
    final response = await source.request(20, 35);
    expect(response.contentLength, 15);
    expect(response.offset, 20);
    expect(
        await response.stream.expand((b) => b).toList(), audio.sublist(20, 35));
    expect(requests, ['bytes=20-34']);
    expect(await dir.list().isEmpty, isTrue);
  });

  test('403 mid-stream renews only the missing range', () async {
    mode = 'expire';
    final response = await source.request();
    expect(await response.stream.expand((b) => b).toList(), audio);
    expect(requests,
        ['bytes=0-524287', 'bytes=524288-524319', 'bytes=524288-524319']);
  });

  test('resumes a partial download without duplicating bytes', () async {
    final destination = File('${dir.path}/saved.part');
    await destination.writeAsBytes(audio.sublist(0, 75));
    final progress = <int>[];
    await source.downloadTo(destination, 75, progress.add);
    expect(requests, ['bytes=75-524319']);
    expect(progress.last, audio.length);
    expect(await destination.readAsBytes(), audio);
  });

  test('truncated audio fails and cleans up temporary files', () async {
    mode = 'short';
    final response = await source.request();
    await expectLater(
        response.stream.drain<void>(), throwsA(isA<HttpException>()));
    expect(await dir.list().isEmpty, isTrue);
  });

  test('a server ignoring Range still returns the requested slice', () async {
    mode = 'full';
    final response = await source.request(50, 60);
    expect(
        await response.stream.expand((b) => b).toList(), audio.sublist(50, 60));
  });
}

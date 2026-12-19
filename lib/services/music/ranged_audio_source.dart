// ignore_for_file: experimental_member_use

import 'dart:io';
import 'dart:math';

import 'package:just_audio/just_audio.dart';
import 'package:estrella_music/models/hm_streaming_data.dart';

/// Some signed streams reject open-ended reads even when the URL is valid.
/// Translate the player's exclusive end into bounded HTTP ranges.
class RangedAudioSource extends StreamAudioSource {
  RangedAudioSource({
    required this.uri,
    required this.headers,
    required this.length,
    required this.mimeType,
    this.cacheFile,
    this.renew,
    super.tag,
  });

  final Uri uri;
  final Map<String, String> headers;
  final int length;
  final String mimeType;
  final File? cacheFile;
  final Future<Audio?> Function()? renew;
  static const blockSize = 512 * 1024;

  Future<void> downloadTo(
    File destination,
    int offset,
    void Function(int) onProgress,
  ) async {
    final response = await request(offset);
    final output = await destination.open(mode: FileMode.append);
    try {
      if (await output.length() != offset) {
        throw const FileSystemException('Partial file changed during resume');
      }
      await for (final data in response.stream) {
        await output.writeFrom(data);
        offset += data.length;
        onProgress(offset);
      }
    } finally {
      await output.close();
    }
  }

  @override
  Future<StreamAudioResponse> request([int? start, int? end]) async {
    final first = start ?? 0;
    final limit = min(end ?? length, length);
    if (first < 0 || first >= limit) throw RangeError('Invalid audio range');
    return StreamAudioResponse(
      sourceLength: length,
      contentLength: limit - first,
      offset: first,
      contentType: mimeType.split(';').first,
      stream: _read(first, limit),
    );
  }

  Stream<List<int>> _read(int first, int limit) async* {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    const timeout = Duration(seconds: 15);
    File? partial;
    var currentUri = uri;
    var currentHeaders = headers;
    var renewals = 0;
    try {
      if (first == 0 && limit == length && cacheFile != null) {
        try {
          await cacheFile!.parent.create(recursive: true);
          final temp = await cacheFile!.parent.createTemp('stream-');
          partial = File('${temp.path}/audio.part');
        } on FileSystemException {
          // Cache failures must not interrupt playback.
        }
      }
      for (var pos = first; pos < limit;) {
        final last = min(limit, pos + blockSize) - 1;
        final req = await client.getUrl(currentUri).timeout(timeout);
        currentHeaders.forEach(req.headers.set);
        req.headers.set(HttpHeaders.rangeHeader, 'bytes=$pos-$last');
        final res = await req.close().timeout(timeout);
        if ((res.statusCode == 403 || res.statusCode == 410) &&
            renew != null &&
            renewals < 2) {
          await res.listen(null).cancel();
          renewals++;
          final next = await renew!();
          // Never splice another encoding into bytes already sent to a decoder.
          if (next == null ||
              next.size != length ||
              next.mimeType != mimeType) {
            throw const HttpException('Incompatible replacement stream');
          }
          currentUri = Uri.parse(next.url);
          currentHeaders = next.headers;
          continue;
        }
        if (res.statusCode == HttpStatus.ok) {
          // An origin may ignore Range. Never append a second full response.
          if (pos != first || res.contentLength != length) {
            throw const HttpException('Unexpected full audio response');
          }
        } else if (res.statusCode != HttpStatus.partialContent ||
            res.headers.value(HttpHeaders.contentRangeHeader) !=
                'bytes $pos-$last/$length') {
          throw HttpException('Invalid audio range (HTTP ${res.statusCode})');
        }
        final full = res.statusCode == HttpStatus.ok;
        final stop = full ? limit : last + 1;
        var skip = full ? first : 0;
        await for (final bytes in res.timeout(timeout)) {
          final from = min(skip, bytes.length);
          skip -= from;
          if (from == bytes.length) continue;
          final data =
              bytes.sublist(from, min(bytes.length, from + stop - pos));
          pos += data.length;
          if (partial != null) {
            try {
              await partial.writeAsBytes(data, mode: FileMode.append);
              if (pos == length) await partial.rename(cacheFile!.path);
            } on FileSystemException {
              await _discard(partial);
              partial = null;
            }
          }
          yield data;
          if (full && pos == stop) break;
        }
        if (pos != stop) throw const HttpException('Truncated audio range');
      }
    } finally {
      client.close(force: true);
      if (partial != null) await _discard(partial);
    }
  }

  static Future<void> _discard(File partial) async {
    try {
      if (await partial.exists()) await partial.delete();
      await partial.parent.delete();
    } on FileSystemException {
      // Best effort for a cancelled or completed request.
    }
  }
}

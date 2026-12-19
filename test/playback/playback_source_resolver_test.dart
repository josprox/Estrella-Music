import 'package:flutter_test/flutter_test.dart';
import 'package:audio_service/audio_service.dart';
import 'package:estrella_music/models/hm_streaming_data.dart';
import 'package:estrella_music/music_provider/models/playback_source.dart';
import 'package:estrella_music/services/music/playback_source_resolver.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('PlaybackSourceResolver', () {
    test(
        'audioFromPlaybackSource converts PlaybackSource to Audio model with headers and opus codec',
        () {
      final source = PlaybackSource(
        type: PlaybackSourceType.authorizedStream,
        uri: Uri.parse('https://stream.example.com/audio.opus'),
        mimeType: 'audio/opus',
        bitrate: 160000,
        contentLength: 3476984,
        loudnessDb: -7.5,
        headers: {'Authorization': 'Bearer token123'},
      );

      final audio = PlaybackSourceResolver.audioFromPlaybackSource(source);

      expect(audio.url, 'https://stream.example.com/audio.opus');
      expect(audio.audioCodec, Codec.opus);
      expect(audio.bitrate, 160000);
      expect(audio.size, 3476984);
      expect(audio.loudnessDb, -7.5);
      expect(audio.headers['Authorization'], 'Bearer token123');
      expect(audio.mimeType, 'audio/opus');
    });

    test(
        'audioFromPlaybackSource converts mp4/m4a PlaybackSource to mp4a Codec',
        () {
      final source = PlaybackSource(
        type: PlaybackSourceType.authorizedStream,
        uri: Uri.parse('https://stream.example.com/audio.m4a'),
        mimeType: 'audio/mp4',
        bitrate: 256000,
        loudnessDb: -14.0,
      );

      final audio = PlaybackSourceResolver.audioFromPlaybackSource(source);

      expect(audio.url, 'https://stream.example.com/audio.m4a');
      expect(audio.audioCodec, Codec.mp4a);
      expect(audio.bitrate, 256000);
      expect(audio.loudnessDb, -14.0);
    });

    test('cache filename is isolated by provider and profile', () {
      const song = MediaItem(
        id: 'same-song',
        title: 'Song',
        extras: {
          'providerId': 'joss.streaming',
          'profileId': 'profile/a',
        },
      );

      expect(
        PlaybackSourceResolver.cacheFileName(song.id, song),
        'joss.streaming__profile_a__same-song.mp3',
      );
    });
  });
}

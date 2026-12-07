import 'package:estrella_music/services/music/playback_completion_policy.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PlaybackCompletionPolicy', () {
    test('uses the native duration instead of shorter rounded metadata', () {
      expect(
        PlaybackCompletionPolicy.effectiveDuration(
          playerDuration: const Duration(minutes: 3),
          metadataDuration: const Duration(minutes: 2, seconds: 58),
        ),
        const Duration(minutes: 3),
      );
    });

    test('does not cut the last second and a half', () {
      expect(
        PlaybackCompletionPolicy.isAtActualEnd(
          position: const Duration(minutes: 2, seconds: 58, milliseconds: 500),
          duration: const Duration(minutes: 3),
        ),
        isFalse,
      );
    });

    test('accepts only a small native timing tolerance at the end', () {
      expect(
        PlaybackCompletionPolicy.isAtActualEnd(
          position: const Duration(minutes: 2, seconds: 59, milliseconds: 900),
          duration: const Duration(minutes: 3),
        ),
        isTrue,
      );
    });

    test('falls back to metadata when native duration is unavailable', () {
      expect(
        PlaybackCompletionPolicy.effectiveDuration(
          playerDuration: null,
          metadataDuration: const Duration(minutes: 4),
        ),
        const Duration(minutes: 4),
      );
    });
  });
}

import 'package:audio_service/audio_service.dart';
import 'package:estrella_music/services/stats/wrapped_stats_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WrappedStatsService', () {
    test('isWrappedSeason returns true only in December', () {
      expect(WrappedStatsService.isWrappedSeason(DateTime(2026, 12, 1)), isTrue);
      expect(WrappedStatsService.isWrappedSeason(DateTime(2026, 12, 31)), isTrue);
      expect(WrappedStatsService.isWrappedSeason(DateTime(2026, 11, 30)), isFalse);
      expect(WrappedStatsService.isWrappedSeason(DateTime(2026, 1, 1)), isFalse);
    });

    test('summarizeSongs aggregates top song, artist, album, peak hour and streak', () {
      final day1 = DateTime(2026, 11, 21, 22, 15).millisecondsSinceEpoch;
      final day2 = DateTime(2026, 11, 22, 22, 30).millisecondsSinceEpoch;

      final songs = [
        MediaItem(
          id: 's1',
          title: 'Rayo de Sol',
          artist: 'Nicki Nicole',
          album: 'No caigas en las trampas',
          duration: const Duration(minutes: 3),
          extras: {
            'totalPlayTime': 900, // 15 min -> ~5 plays
            'lastPlayed': day2,
          },
        ),
        MediaItem(
          id: 's2',
          title: 'Otra Noche',
          artist: 'Nicki Nicole',
          album: 'Alma',
          duration: const Duration(minutes: 3),
          extras: {
            'totalPlayTime': 360, // 6 min -> ~2 plays
            'lastPlayed': day1,
          },
        ),
      ];

      final summary = WrappedStatsService.summarizeSongs(songs, year: 2026);
      expect(summary.hasData, isTrue);
      expect(summary.totalMinutes, 21);
      expect(summary.totalPlays, 7);
      expect(summary.uniqueArtists, 1);
      expect(summary.uniqueAlbums, 2);
      expect(summary.topSong?.title, 'Rayo de Sol');
      expect(summary.topArtist?.title, 'Nicki Nicole');
      expect(summary.topAlbum?.title, 'No caigas en las trampas');
      expect(summary.peakHour, 22);
      expect(summary.peakMonth, 11);
      expect(summary.longestStreakDays, 2);
      expect(summary.biggestDay, DateTime(2026, 11, 22));
      expect(summary.personality.title, 'Noctámbulo Melómano');
      expect(summary.dayPeriodPlays['evening'], 7);
    });
  });
}

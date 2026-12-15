import 'dart:math';

import 'package:audio_service/audio_service.dart';
import 'package:estrella_music/models/media_item_builder.dart';
import 'package:estrella_music/services/storage/sqlite_store.dart';

class WrappedRankedItem {
  const WrappedRankedItem({
    required this.title,
    required this.subtitle,
    required this.plays,
    required this.minutes,
    this.artUri,
    this.mediaItem,
  });

  final String title;
  final String subtitle;
  final int plays;
  final int minutes;
  final Uri? artUri;
  final MediaItem? mediaItem;
}

class WrappedPersonality {
  const WrappedPersonality({
    required this.title,
    required this.tagline,
    required this.traits,
  });

  final String title;
  final String tagline;
  final List<String> traits;
}

class WrappedSummary {
  const WrappedSummary({
    required this.year,
    required this.totalPlays,
    required this.totalMinutes,
    required this.uniqueArtists,
    required this.uniqueAlbums,
    required this.uniqueSongs,
    required this.peakHour,
    required this.peakHourPlays,
    required this.hourlyPlays,
    required this.monthlyPlays,
    required this.peakMonth,
    required this.weekdayPlays,
    required this.favoriteWeekday,
    required this.dayPeriodPlays,
    required this.longestStreakDays,
    required this.longestSessionMinutes,
    required this.biggestDay,
    required this.biggestDayPlays,
    required this.activeDays,
    required this.topSongs,
    required this.topArtists,
    required this.topAlbums,
    required this.personality,
  });

  final int year;
  final int totalPlays;
  final int totalMinutes;
  final int uniqueArtists;
  final int uniqueAlbums;
  final int uniqueSongs;
  final int peakHour;
  final int peakHourPlays;
  final List<int> hourlyPlays;
  final List<int> monthlyPlays; // 12 entries (Jan..Dec)
  final int peakMonth; // 1..12
  final List<int> weekdayPlays; // 7 entries (Mon..Sun)
  final int favoriteWeekday; // 1..7 (DateTime.monday..sunday)
  final Map<String, int> dayPeriodPlays; // morning, afternoon, evening, night
  final int longestStreakDays;
  final int longestSessionMinutes;
  final DateTime? biggestDay;
  final int biggestDayPlays;
  final Set<DateTime> activeDays;
  final List<WrappedRankedItem> topSongs;
  final List<WrappedRankedItem> topArtists;
  final List<WrappedRankedItem> topAlbums;
  final WrappedPersonality personality;

  bool get hasData => totalPlays > 0 || topSongs.isNotEmpty;

  WrappedRankedItem? get topSong => topSongs.isNotEmpty ? topSongs.first : null;
  WrappedRankedItem? get topArtist =>
      topArtists.isNotEmpty ? topArtists.first : null;
  WrappedRankedItem? get topAlbum =>
      topAlbums.isNotEmpty ? topAlbums.first : null;

  double get totalHours => totalMinutes / 60.0;

  int get topArtistSharePercent {
    if (totalPlays <= 0 || topArtist == null) return 0;
    return ((topArtist!.plays / totalPlays) * 100).round().clamp(1, 100);
  }
}

/// Computes annual Wrapped listening statistics from local boxes (`SongsCache`,
/// `LIBRP`, `LIBFAV`) and gates visibility to December.
class WrappedStatsService {
  /// Wrapped is visible exclusively during December.
  static bool isWrappedSeason([DateTime? now]) {
    final current = now ?? DateTime.now();
    return current.month == DateTime.december;
  }

  static Future<WrappedSummary> loadCurrentYearSummary({DateTime? now}) async {
    final targetYear = (now ?? DateTime.now()).year;
    final itemsById = <String, MediaItem>{};

    for (final boxName in const ['SongsCache', 'LIBRP', 'LIBFAV']) {
      try {
        final box = await SqliteStore.openBox(boxName);
        for (final raw in box.values) {
          if (raw is! Map) continue;
          final song = MediaItemBuilder.fromJson(raw);
          if (song.id.isEmpty) continue;
          final existing = itemsById[song.id];
          if (existing == null) {
            itemsById[song.id] = song;
          } else {
            final existingPlay =
                existing.extras?['totalPlayTime'] as int? ?? 0;
            final nextPlay = song.extras?['totalPlayTime'] as int? ?? 0;
            if (nextPlay > existingPlay) {
              itemsById[song.id] = song;
            }
          }
        }
      } catch (_) {}
    }

    return summarizeSongs(itemsById.values.toList(), year: targetYear);
  }

  /// Pure computation helper for unit testing and UI rendering.
  static WrappedSummary summarizeSongs(
    List<MediaItem> songs, {
    required int year,
  }) {
    final hourlyPlays = List<int>.filled(24, 0);
    final monthlyPlays = List<int>.filled(12, 0);
    final weekdayPlays = List<int>.filled(7, 0);
    final dayPeriodPlays = <String, int>{
      'morning': 0, // 06..11
      'afternoon': 0, // 12..17
      'evening': 0, // 18..23
      'night': 0, // 00..05
    };
    final playsByDay = <DateTime, int>{};
    final songRankings = <WrappedRankedItem>[];
    final artistSeconds = <String, int>{};
    final artistPlays = <String, int>{};
    final artistArt = <String, Uri?>{};
    final albumSeconds = <String, int>{};
    final albumPlays = <String, int>{};
    final albumArtist = <String, String>{};
    final albumArt = <String, Uri?>{};

    int totalPlays = 0;
    int totalSeconds = 0;
    int longestSessionSeconds = 0;

    for (final song in songs) {
      final playSeconds = max(0, song.extras?['totalPlayTime'] as int? ?? 0);
      final lastPlayedRaw = song.extras?['lastPlayed'];
      final lastPlayedDt = _parseLastPlayed(lastPlayedRaw);

      final isPlayedInYear =
          (lastPlayedDt != null && lastPlayedDt.year == year) ||
              (lastPlayedDt == null && playSeconds > 0);
      if (!isPlayedInYear && playSeconds <= 0) continue;

      final durationSecs = max(60, song.duration?.inSeconds ?? 180);
      final estimatedPlays = playSeconds > 0
          ? max(1, (playSeconds / durationSecs).round())
          : (lastPlayedDt != null && lastPlayedDt.year == year ? 1 : 0);

      if (estimatedPlays == 0 && playSeconds == 0) continue;

      totalPlays += estimatedPlays;
      totalSeconds += playSeconds;
      if (playSeconds > longestSessionSeconds) {
        longestSessionSeconds = playSeconds;
      }

      if (lastPlayedDt != null && lastPlayedDt.year == year) {
        final h = lastPlayedDt.hour;
        hourlyPlays[h] += estimatedPlays;
        monthlyPlays[lastPlayedDt.month - 1] += estimatedPlays;
        weekdayPlays[lastPlayedDt.weekday - 1] += estimatedPlays;
        if (h >= 6 && h < 12) {
          dayPeriodPlays['morning'] =
              dayPeriodPlays['morning']! + estimatedPlays;
        } else if (h >= 12 && h < 18) {
          dayPeriodPlays['afternoon'] =
              dayPeriodPlays['afternoon']! + estimatedPlays;
        } else if (h >= 18) {
          dayPeriodPlays['evening'] =
              dayPeriodPlays['evening']! + estimatedPlays;
        } else {
          dayPeriodPlays['night'] = dayPeriodPlays['night']! + estimatedPlays;
        }

        final dayKey =
            DateTime(lastPlayedDt.year, lastPlayedDt.month, lastPlayedDt.day);
        playsByDay[dayKey] = (playsByDay[dayKey] ?? 0) + estimatedPlays;
      }

      final artistName = _cleanLabel(song.artist) ?? 'Artista desconocido';
      final albumName = _cleanLabel(song.album) ?? song.title;

      songRankings.add(
        WrappedRankedItem(
          title: song.title,
          subtitle: artistName,
          plays: estimatedPlays,
          minutes: playSeconds ~/ 60,
          artUri: song.artUri,
          mediaItem: song,
        ),
      );

      artistSeconds[artistName] =
          (artistSeconds[artistName] ?? 0) + playSeconds;
      artistPlays[artistName] = (artistPlays[artistName] ?? 0) + estimatedPlays;
      if (artistArt[artistName] == null && song.artUri != null) {
        artistArt[artistName] = song.artUri;
      }

      final albumKey = '$albumName::$artistName';
      albumSeconds[albumKey] = (albumSeconds[albumKey] ?? 0) + playSeconds;
      albumPlays[albumKey] = (albumPlays[albumKey] ?? 0) + estimatedPlays;
      albumArtist.putIfAbsent(albumKey, () => artistName);
      if (albumArt[albumKey] == null && song.artUri != null) {
        albumArt[albumKey] = song.artUri;
      }
    }

    songRankings.sort((a, b) {
      final byMins = b.minutes.compareTo(a.minutes);
      return byMins != 0 ? byMins : b.plays.compareTo(a.plays);
    });

    final topArtists = artistPlays.keys.map((name) {
      return WrappedRankedItem(
        title: name,
        subtitle: '',
        plays: artistPlays[name] ?? 0,
        minutes: (artistSeconds[name] ?? 0) ~/ 60,
        artUri: artistArt[name],
      );
    }).toList()
      ..sort((a, b) {
        final byMins = b.minutes.compareTo(a.minutes);
        return byMins != 0 ? byMins : b.plays.compareTo(a.plays);
      });

    final topAlbums = albumPlays.keys.map((key) {
      final title = key.split('::').first;
      return WrappedRankedItem(
        title: title,
        subtitle: albumArtist[key] ?? '',
        plays: albumPlays[key] ?? 0,
        minutes: (albumSeconds[key] ?? 0) ~/ 60,
        artUri: albumArt[key],
      );
    }).toList()
      ..sort((a, b) {
        final byMins = b.minutes.compareTo(a.minutes);
        return byMins != 0 ? byMins : b.plays.compareTo(a.plays);
      });

    int peakHour = 20;
    int peakHourPlays = 0;
    for (int h = 0; h < 24; h++) {
      if (hourlyPlays[h] > peakHourPlays) {
        peakHourPlays = hourlyPlays[h];
        peakHour = h;
      }
    }

    int peakMonth = DateTime.december;
    int peakMonthPlays = 0;
    for (int m = 0; m < 12; m++) {
      if (monthlyPlays[m] > peakMonthPlays) {
        peakMonthPlays = monthlyPlays[m];
        peakMonth = m + 1;
      }
    }

    int favoriteWeekday = DateTime.saturday;
    int favWeekdayPlays = 0;
    for (int d = 0; d < 7; d++) {
      if (weekdayPlays[d] > favWeekdayPlays) {
        favWeekdayPlays = weekdayPlays[d];
        favoriteWeekday = d + 1;
      }
    }

    DateTime? biggestDay;
    int biggestDayPlays = 0;
    for (final entry in playsByDay.entries) {
      if (entry.value > biggestDayPlays) {
        biggestDayPlays = entry.value;
        biggestDay = entry.key;
      }
    }

    final sortedDays = playsByDay.keys.toList()..sort();
    int longestStreak = sortedDays.isEmpty ? 0 : 1;
    int currentStreak = sortedDays.isEmpty ? 0 : 1;
    for (int i = 1; i < sortedDays.length; i++) {
      if (sortedDays[i].difference(sortedDays[i - 1]).inDays == 1) {
        currentStreak++;
        if (currentStreak > longestStreak) longestStreak = currentStreak;
      } else {
        currentStreak = 1;
      }
    }

    final totalMinutes = totalSeconds ~/ 60;
    final personality = _derivePersonality(
      peakHour: peakHour,
      totalMinutes: totalMinutes,
      uniqueArtists: artistPlays.length,
      uniqueSongs: songRankings.length,
      longestStreak: longestStreak,
      topSongPlays: songRankings.isNotEmpty ? songRankings.first.plays : 0,
      totalPlays: totalPlays,
    );

    return WrappedSummary(
      year: year,
      totalPlays: totalPlays,
      totalMinutes: totalMinutes,
      uniqueArtists: artistPlays.length,
      uniqueAlbums: albumPlays.length,
      uniqueSongs: songRankings.length,
      peakHour: peakHour,
      peakHourPlays: peakHourPlays,
      hourlyPlays: hourlyPlays,
      monthlyPlays: monthlyPlays,
      peakMonth: peakMonth,
      weekdayPlays: weekdayPlays,
      favoriteWeekday: favoriteWeekday,
      dayPeriodPlays: dayPeriodPlays,
      longestStreakDays: longestStreak,
      longestSessionMinutes: longestSessionSeconds ~/ 60,
      biggestDay: biggestDay,
      biggestDayPlays: biggestDayPlays,
      activeDays: playsByDay.keys.toSet(),
      topSongs: songRankings.take(5).toList(),
      topArtists: topArtists.take(5).toList(),
      topAlbums: topAlbums.take(5).toList(),
      personality: personality,
    );
  }

  static WrappedPersonality _derivePersonality({
    required int peakHour,
    required int totalMinutes,
    required int uniqueArtists,
    required int uniqueSongs,
    required int longestStreak,
    required int topSongPlays,
    required int totalPlays,
  }) {
    if (peakHour >= 22 || peakHour < 5) {
      return const WrappedPersonality(
        title: 'Noctámbulo Melómano',
        tagline:
            'Tus mejores sesiones ocurren cuando el mundo baja el volumen. La noche es tu escenario favorito.',
        traits: ['Sesiones nocturnas', 'Vibe envolvente', 'Escucha profunda'],
      );
    }
    if (peakHour >= 5 && peakHour < 11) {
      return const WrappedPersonality(
        title: 'Madrugador con Ritmo',
        tagline:
            'Empiezas el día con música antes que nadie. Tu playlist es tu café de la mañana.',
        traits: ['Energía matutina', 'Constancia', 'Buen humor'],
      );
    }
    if (uniqueArtists >= 15 &&
        uniqueSongs > 0 &&
        (uniqueArtists / uniqueSongs) >= 0.45) {
      return const WrappedPersonality(
        title: 'Explorador Sin Fronteras',
        tagline:
            'No te encasillas en un solo sonido: saltas entre artistas y descubres joyas nuevas todo el año.',
        traits: ['Curiosidad', 'Versátil', 'Descubridor'],
      );
    }
    if (totalPlays > 0 && (topSongPlays / totalPlays) >= 0.25) {
      return const WrappedPersonality(
        title: 'Fiel al Replay',
        tagline:
            'Cuando una canción te atrapa, no la sueltas. Sabes exactamente qué himno poner en bucle.',
        traits: ['Lealtad musical', 'Modo replay', 'Himnos propios'],
      );
    }
    if (totalMinutes >= 600 || longestStreak >= 7) {
      return const WrappedPersonality(
        title: 'Maratonista Musical',
        tagline:
            'La música te acompaña en cada paso del año. Tus rachas y horas escuchadas lo confirman.',
        traits: ['Imparable', 'Banda sonora diaria', 'Alta fidelidad'],
      );
    }
    return const WrappedPersonality(
      title: 'Curador de Momentos',
      tagline:
          'Cada canción que eliges tiene su lugar perfecto. Construyes el soundtrack exacto de tu año.',
      traits: ['Buen gusto', 'Equilibrio', 'Auténtico'],
    );
  }

  static String? _cleanLabel(String? raw) {
    final trimmed = raw?.trim();
    if (trimmed == null ||
        trimmed.isEmpty ||
        trimmed.toLowerCase() == 'null') {
      return null;
    }
    return trimmed;
  }

  static DateTime? _parseLastPlayed(dynamic raw) {
    if (raw == null) return null;
    if (raw is int && raw > 0) {
      // Handle both seconds and milliseconds timestamps.
      final ms = raw < 100000000000 ? raw * 1000 : raw;
      return DateTime.fromMillisecondsSinceEpoch(ms);
    }
    if (raw is String && raw.trim().isNotEmpty) {
      final asInt = int.tryParse(raw.trim());
      if (asInt != null) return _parseLastPlayed(asInt);
      return DateTime.tryParse(raw.trim());
    }
    return null;
  }
}
